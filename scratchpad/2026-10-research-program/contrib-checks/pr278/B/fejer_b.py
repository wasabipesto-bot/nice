#!/usr/bin/env python3
"""PR 278, referee B: own checks, written from the record (TRANSFER.md §2.2) and the
statements printed in the notes. Standard library only. Hits and hypotheses in exact
rationals; exponential sums in Decimal at 70 significant digits.

Error budget: e(y) is computed after an exact reduction of y modulo 1 (Fraction), a quarter-turn
split, and a Taylor series on |theta| <= pi/4 truncated below 1e-75; with prec 70 each value has
absolute error < 1e-66. A sum of m such values has error < m*1e-66; m <= 2e6 here, so every sum
and every bound below is correct to better than 1e-58 absolutely. A comparison is called
decided only if its margin exceeds 1e-50; otherwise it is printed as UNDECIDED.
"""
import sys, random
from fractions import Fraction as Q
from decimal import Decimal as D, getcontext

getcontext().prec = 70
MAXTERMS = 2_000_000          # size limit: total samples in any one family
TOL = D("1e-50")

def _atan_inv(x):
    x = D(x); x2 = x * x; p = 1 / x; s = p; k = 1; sign = -1
    eps = D(10) ** -80
    while True:
        p /= x2
        t = p / (2 * k + 1)
        if t < eps:
            return s
        s += sign * t; sign = -sign; k += 1

getcontext().prec = 85
PI = 16 * _atan_inv(5) - 4 * _atan_inv(239)
getcontext().prec = 70
PI = +PI
PI2 = PI * PI
FOUR_OVER_PI2 = 4 / PI2

def _cs(theta):
    # cos, sin by Taylor, |theta| <= pi/4
    t2 = theta * theta; c = D(1); s = theta; tc = D(1); ts = theta; k = 1
    eps = D(10) ** -75
    while True:
        tc = -tc * t2 / ((2 * k - 1) * (2 * k)); ts = -ts * t2 / ((2 * k) * (2 * k + 1))
        c += tc; s += ts; k += 1
        if abs(tc) < eps and abs(ts) < eps:
            return c, s

def e(y):
    """exp(2 pi i y) for rational y, as (re, im)."""
    y = Q(y); y -= (y.numerator // y.denominator)        # [0,1)
    q = round(4 * y)                                     # 0..4
    r = y - Q(q, 4)                                      # [-1/8, 1/8]
    if r == 0:
        c, s = D(1), D(0)
    else:
        c, s = _cs(2 * PI * D(r.numerator) / D(r.denominator))
    q %= 4
    for _ in range(q):                                   # multiply by i
        c, s = -s, c
    return c, s

def dist(x):
    x = Q(x); f = x - (x.numerator // x.denominator)
    return min(f, 1 - f)

def near(rho, x):
    return dist(x) <= Q(rho)

def moments(xs, H):
    """A_h = sum_i e(h x_i), h = 0..H-1, and sum_i |D_H(x_i)|^2 computed directly."""
    assert len(xs) <= MAXTERMS
    A = [[D(0), D(0)] for _ in range(H)]
    direct = D(0)
    for x in xs:
        bc, bs = D(0), D(0)
        for h in range(H):
            c, s = e(h * Q(x)); A[h][0] += c; A[h][1] += s; bc += c; bs += s
        direct += bc * bc + bs * bs
    return A, direct

def nrm(z):
    return (z[0] * z[0] + z[1] * z[1]).sqrt()

def dsqrt(q):
    q = Q(q); return (D(q.numerator) / D(q.denominator)).sqrt()

def dq(q):
    q = Q(q); return D(q.numerator) / D(q.denominator)

def cost(n, H, M, L):
    r = (D(H) * dq(L)).sqrt()
    return PI2 / 4 * (D(n) / H + 8 * dq(M) * r + 36 / r)

OUT = []
def out(*a):
    s = " ".join(str(x) for x in a); OUT.append(s); print(s, flush=True)

class Track:
    """keeps the smallest margin (bound - lhs) and the largest ratio lhs/bound."""
    def __init__(s, name):
        s.name = name; s.n = 0; s.minm = None; s.maxr = None; s.fail = []; s.und = 0
    def add(s, lhs, rhs, where):
        s.n += 1
        m = rhs - lhs
        if abs(m) <= TOL:
            if lhs == 0:
                s.zero = getattr(s, "zero", 0) + 1   # 0 <= rhs, rhs a sum of squares or of norms
            else:
                s.und += 1; s.fail.append(("UNDECIDED", where, str(lhs)[:20], str(rhs)[:20]))
        elif m < 0:
            s.fail.append((where, str(lhs)[:20], str(rhs)[:20]))
        if s.minm is None or m < s.minm[0]:
            s.minm = (m, where)
        if rhs > 0:
            r = D(lhs) / rhs
            if s.maxr is None or r > s.maxr[0]:
                s.maxr = (r, where)
    def report(s):
        out(f"[{s.name}] cases={s.n} failures={len(s.fail) - s.und} undecided(lhs>0)={s.und} "
            f"lhs=0 with |rhs|<=1e-50 (holds: rhs>=0 by its form)={getattr(s, 'zero', 0)}")
        if s.minm: out(f"   smallest margin {s.minm[0]:.6e} at {s.minm[1]}")
        if s.maxr: out(f"   largest ratio lhs/bound {s.maxr[0]:.12f} at {s.maxr[1]}")
        for f in s.fail[:5]: out("   FAIL", f)

# ---------------------------------------------------------------- S1 kernel
def kernel_direct(H, x):
    bc, bs = D(0), D(0)
    for a in range(H):
        c, s = e(a * Q(x)); bc += c; bs += s
    return (bc * bc + bs * bs) / H

def sin_pi(q):
    # sin(pi q) for rational q
    c, s = e(Q(q) / 2); return s

def kernel_closed(H, x):
    x = Q(x)
    if dist(x) == 0: return D(H)
    a = sin_pi(H * x); b = sin_pi(x)
    return a * a / (H * b * b)

def S1():
    out("== S1 kernel lower bound F_H(x) >= (4/pi^2) H on ||x|| <= 1/(2H)")
    tk = Track("kernel, direct block sum, H<=300")
    tc = Track("kernel, closed form sin^2(pi H x)/(H sin^2(pi x)), H up to 1e6")
    ints = 0
    for H in list(range(1, 301)):
        r = Q(1, 2 * H)
        for z in (-13, 0, 7):
            pts = [Q(z)] + [z + sg * r * Q(k, 7) for sg in (-1, 1) for k in range(1, 8)]
            for x in pts:
                F = kernel_direct(H, x)
                if dist(x) == 0:
                    assert F == D(H), (H, x, F); ints += 1
                tk.add(FOUR_OVER_PI2 * H, F, f"H={H} x={x}")
                if dist(x) != 0:
                    Fc = kernel_closed(H, x)
                    assert abs(Fc - F) < D("1e-55"), (H, x)
    for H in (500, 1000, 3000, 10**4, 10**5, 10**6):
        r = Q(1, 2 * H)
        for x in (r, -r, 7 + r, -13 - r, r * Q(1, 3)):
            tc.add(FOUR_OVER_PI2 * H, kernel_closed(H, x), f"H={H} x={x}")
    tk.report(); tc.report(); out(f"   integers tested (F == H exactly): {ints}")
    # endpoint ratio and its expansion
    for H in (1, 2, 3, 10, 100, 1000, 10**6):
        F = kernel_closed(H, Q(1, 2 * H))
        out(f"   H={H}: F_H(1/(2H)) / (4H/pi^2) - 1 = {F / (FOUR_OVER_PI2 * H) - 1:.6e}")
    # Mutant K1: constant raised by factor (1+eps): first H where the endpoint fails
    out("-- mutant K1 (4/pi^2 raised to (1+eps)4/pi^2): first failing H at the endpoint")
    for eps in (D("1e-1"), D("1e-2"), D("1e-4"), D("1e-6")):
        lo, hi = 1, 1
        while kernel_closed(hi, Q(1, 2 * hi)) >= (1 + eps) * FOUR_OVER_PI2 * hi:
            lo, hi = hi, hi * 2
            if hi > 10**8: break
        while hi - lo > 1:
            mid = (lo + hi) // 2
            if kernel_closed(mid, Q(1, 2 * mid)) >= (1 + eps) * FOUR_OVER_PI2 * mid: lo = mid
            else: hi = mid
        out(f"   eps={eps}: fails first at H={hi} (monotone in H checked by bisection only)")
    # Mutant K2: radius (1+eps)/(2H)
    out("-- mutant K2 (radius (1+eps)/(2H)): sign of F - 4H/pi^2 at the enlarged endpoint")
    for H in (1, 2, 3, 10, 100, 1000, 10**4):
        row = []
        for eps in (Q(1, 10), Q(1, 100), Q(1, 1000), Q(1, 10**5)):
            x = (1 + eps) / (2 * H)
            m = kernel_closed(H, x) - FOUR_OVER_PI2 * H
            row.append(f"eps={eps}:{'holds' if m > 0 else 'FAILS'}")
        out(f"   H={H}: " + " ".join(row))

# ---------------------------------------------------------------- S2 expansion and counts
def families(H, rng):
    r = Q(1, 2 * H)
    fam = {}
    fam["empty"] = []
    fam["one integer"] = [Q(-3)]
    fam["one endpoint"] = [Q(5) + r]
    fam["endpoints both sides, 3 translates"] = [z + s * r for z in (-13, 0, 7) for s in (-1, 1)]
    fam["repeated endpoint x9"] = [Q(-2) - r] * 9
    fam["repeated generic x5"] = [Q(17, 13)] * 5
    fam["half (two nearest integers)"] = [Q(1, 2), Q(-1, 2)]
    fam["just beyond endpoint"] = [r * Q(1001, 1000), -r * Q(1001, 1000) + 4]
    for n in (H, 3 * H, 7 * H + 1, 50):
        fam[f"progression i/{n}"] = [Q(i, n) for i in range(n)]
        fam[f"progression i/{n} - 2 + 1/(5n)"] = [Q(i, n) - 2 + Q(1, 5 * n) for i in range(n)]
    fam["uniform inside the window (40)"] = [r * Q(2 * k - 39, 39) for k in range(40)]
    fam["random rationals (60)"] = [Q(rng.randint(-5000, 5000), rng.randint(1, 997)) for _ in range(60)]
    fam["random near integers (60)"] = [Q(rng.randint(-9, 9)) + Q(rng.randint(-1000, 1000), 1000) * r * 2 for _ in range(60)]
    return fam

def S2():
    out("== S2 expansion, weighted, count_subset, count")
    rng = random.Random(278)
    tw = Track("weighted: |T|(4/pi^2)H^2 <= H|S| + 2 sum (H-h) Re A_h")
    tcs = Track("count_subset: |T| <= pi^2/(4H)(|S| + 2 sum |A_h|)")
    tct = Track("count at rho in {1/(2H), 1/(3H), 0, -1}")
    mut = {k: Track(k) for k in (
        "M1 weighted with 4/pi^2 -> 0.41", "M2 weighted, hits at radius 1.001/(2H)",
        "M3 weighted, multiplicity H for H-h", "M4 weighted, diagonal left out",
        "M5 count_subset with sum |A_h| (no 2)", "M1b count_subset with pi^2/4 -> 1")}
    exp_err = D(0); nf = 0
    # multiplicities, exactly
    for H in range(1, 200):
        cnt = {}
        for a in range(H):
            for b in range(H):
                cnt[a - b] = cnt.get(a - b, 0) + 1
        assert all(cnt[h] == H - abs(h) for h in range(1 - H, H)) and len(cnt) == 2 * H - 1
    out("   multiplicities: #{(a,b) in [0,H)^2 : a-b = h} = H-|h| for all |h|<H, H<200 (exact): ok")
    for H in (1, 2, 3, 4, 5, 7, 8, 10, 16, 32, 64, 101):
        for name, xs in families(H, rng).items():
            nf += 1
            A, direct = moments(xs, H)
            S = len(xs)
            assert A[0][0] == S and A[0][1] == 0
            re_sum = sum(((H - h) * A[h][0] for h in range(1, H)), D(0))
            rhs_w = S * H + 2 * re_sum
            exp_err = max(exp_err, abs(direct - rhs_w))
            hits = [i for i, x in enumerate(xs) if near(Q(1, 2 * H), x)]
            abs_sum = sum((nrm(A[h]) for h in range(1, H)), D(0))
            cs = PI2 / (4 * H) * (S + 2 * abs_sum)
            subsets = [hits, hits[::2], hits[1:2]]
            for T in subsets:
                tw.add(len(T) * FOUR_OVER_PI2 * H * H, rhs_w, f"H={H} {name} |T|={len(T)}")
                tcs.add(D(len(T)), cs, f"H={H} {name} |T|={len(T)}")
            for rho in (Q(1, 2 * H), Q(1, 3 * H), Q(0), Q(-1)):
                c = sum(1 for x in xs if near(rho, x))
                tct.add(D(c), cs, f"H={H} {name} rho={rho}")
            T = len(hits)
            mut["M1 weighted with 4/pi^2 -> 0.41"].add(T * D("0.41") * H * H, rhs_w, f"H={H} {name}")
            mut["M3 weighted, multiplicity H for H-h"].add(T * FOUR_OVER_PI2 * H * H,
                S * H + 2 * H * sum((A[h][0] for h in range(1, H)), D(0)), f"H={H} {name}")
            mut["M4 weighted, diagonal left out"].add(T * FOUR_OVER_PI2 * H * H, 2 * re_sum, f"H={H} {name}")
            mut["M5 count_subset with sum |A_h| (no 2)"].add(D(T), PI2 / (4 * H) * (S + abs_sum), f"H={H} {name}")
            mut["M1b count_subset with pi^2/4 -> 1"].add(D(T), (S + 2 * abs_sum) / H, f"H={H} {name}")
            T2 = sum(1 for x in xs if near(Q(1001, 2000 * H), x))
            mut["M2 weighted, hits at radius 1.001/(2H)"].add(T2 * FOUR_OVER_PI2 * H * H, rhs_w, f"H={H} {name}")
    # large-H endpoint families for M1 and M2 (one point: rhs = |D_H|^2 in closed form)
    for H in (200, 1000, 10**4):
        F = kernel_closed(H, Q(1, 2 * H)) * H
        mut["M1 weighted with 4/pi^2 -> 0.41"].add(D("0.41") * H * H, F, f"H={H} one endpoint (closed form)")
        F2 = kernel_closed(H, Q(1001, 2000 * H)) * H
        mut["M2 weighted, hits at radius 1.001/(2H)"].add(FOUR_OVER_PI2 * H * H, F2, f"H={H} one point at 1.001/(2H) (closed form)")
    out(f"   families: {nf}; max |sum_i |D_H(x_i)|^2 - (H|S| + 2 sum (H-h) Re A_h)| = {exp_err:.3e}")
    tw.report(); tcs.report(); tct.report()
    out("-- mutants (must fail; otherwise room)")
    for t in mut.values(): t.report()

# ---------------------------------------------------------------- S3 quadratic_count
def S3():
    out("== S3 quadratic_count: samples a(r+j)^2, 0<=j<n; M = max(1, n-1); L = 2|a|")
    tm = Track("quadratic_moment |A_h| <= 4M sqrt(hL) + 9/sqrt(hL)")
    tsb = Track("sum_bound sum_{1<=h<H}|A_h| <= H(4M sqrt(HL) + 18/sqrt(HL))")
    tq = Track("quadratic_count hits <= B(n,H,M,2|a|)")
    mM = Track("mutant M=n-2 in quadratic_count")
    mMm = Track("mutant M=n-2 in quadratic_moment")
    avals = [Q(1, 7), Q(-1, 7), Q(3, 1000), Q(-3, 1000), Q(1), Q(-1), Q(2), Q(1, 2), Q(1, 3), Q(-1, 3),
             Q(1, 10**4), Q(-1, 10**6), Q(1618, 1000), Q(5, 3), Q(1000), Q(1, 2 * 64), Q(99, 100)]
    rvals = [Q(0), Q(1, 3), Q(-7, 2), Q(100), Q(-50)]
    nvals = [0, 1, 2, 3, 5, 10, 50, 200]
    Hs = [1, 2, 3, 5, 8, 16]
    for a in avals:
        L = 2 * abs(a)
        for r in rvals:
            for n in nvals:
                xs = [a * (r + j) ** 2 for j in range(n)]
                Hmax = max(Hs)
                A, _ = moments(xs, Hmax)
                M = max(1, n - 1)
                for H in Hs:
                    w = f"a={a} r={r} n={n} H={H}"
                    for h in range(1, H):
                        rt = dsqrt(h * L)
                        tm.add(nrm(A[h]), 4 * M * rt + 9 / rt, w + f" h={h}")
                        if n >= 3:
                            mMm.add(nrm(A[h]), 4 * (n - 2) * rt + 9 / rt, w + f" h={h}")
                    rt = dsqrt(H * L)
                    tsb.add(sum((nrm(A[h]) for h in range(1, H)), D(0)), H * (4 * M * rt + 18 / rt), w)
                    for rho in (Q(1, 2 * H), Q(1, 5 * H)):
                        hits = sum(1 for x in xs if near(rho, x))
                        tq.add(D(hits), cost(n, H, M, L), w + f" rho={rho}")
                        if n >= 3:
                            mM.add(D(hits), cost(n, H, n - 2, L), w)
    tm.report(); tsb.report(); tq.report(); mM.report(); mMm.report()
    # mutant: n/H left out. Exact hits, no sums needed.
    out("-- mutant: n/H left out of B")
    found = None
    for H in (1, 2):
        for n in (2000, 8000, 20000, 60000):
            M = n - 1
            a = Q(9, 4 * M * H)            # minimises 8M sqrt(HL) + 36/sqrt(HL) at L = 2a
            r = -Q(n - 1, 2)
            hits = sum(1 for j in range(n) if near(Q(1, 2 * H), a * (r + j) ** 2))
            rt = (D(H) * dq(2 * a)).sqrt()
            mutb = PI2 / 4 * (8 * M * rt + 36 / rt)
            full = cost(n, H, M, 2 * a)
            out(f"   H={H} n={n} a={a} r=-(n-1)/2: hits={hits}  B without n/H={mutb:.3f}  B={full:.3f}"
                f"  -> mutant {'FAILS' if hits > mutb else 'holds'}; true bound {'holds' if hits <= full else 'FAILS'}")
    # strongly resonant: integral and half-integral a
    out("-- strongly resonant samples (all or half the phases integral)")
    for a in (Q(1), Q(3), Q(1, 2), Q(-2)):
        for n in (1, 2, 100, 1000):
            for H in (1, 2, 4):
                xs = [a * j * j for j in range(n)]
                hits = sum(1 for x in xs if near(Q(1, 2 * H), x))
                B = cost(n, H, max(1, n - 1), 2 * abs(a))
                out(f"   a={a} n={n} H={H}: hits={hits} B={B:.3f} ratio={D(hits)/B:.4f}")

# ---------------------------------------------------------------- S4 vertex_count
def S4():
    out("== S4 vertex_count: x_u = beta u^2/(3v), |u|<=J; B(2J+1, H, 2J, 2beta/(3|v|))")
    tv = Track("vertex_count, s = all hits / shell-vertex hits / random subsets")
    tm = Track("|A_h| over |u|<=J against 4(2J)sqrt(hL) + 9/sqrt(hL)")
    rng = random.Random(2780)
    bij = 0
    for J in (1, 2, 5, 40, 100):
        for v in (1, -1, 3, -3, 50, -50):
            for beta in (Q(1, 1000), Q(1, 7), Q(1), Q(15)):
                us = list(range(-J, J + 1))
                xs = [beta * u * u / (3 * v) for u in us]
                a = beta / (3 * v); L = 2 * beta / (3 * abs(v))
                assert L == 2 * abs(a)
                xq = [a * (Q(-J) + j) ** 2 for j in range(2 * J + 1)]
                assert xq == xs
                A, _ = moments(xs, 16)
                for H in (1, 2, 3, 8, 16):
                    rho = Q(1, 2 * H)
                    hit_u = [u for u in us if near(rho, beta * u * u / (3 * v))]
                    hit_j = [j for j in range(2 * J + 1) if near(rho, xq[j])]
                    assert [j - J for j in hit_j] == hit_u; bij += 1
                    B = cost(2 * J + 1, H, 2 * J, L)
                    shell = [u for u in hit_u if Q(1, 4) <= Q(-u, 3 * v) <= 1]
                    rand = [u for u in hit_u if rng.random() < 0.5]
                    for name, s in (("all", hit_u), ("vertex in [1/4,1]", shell), ("random half", rand)):
                        tv.add(D(len(s)), B, f"J={J} v={v} beta={beta} H={H} {name}")
                    for h in range(1, H):
                        rt = dsqrt(h * L)
                        tm.add(nrm(A[h]), 4 * (2 * J) * rt + 9 / rt, f"J={J} v={v} beta={beta} h={h}")
    out(f"   bijection u -> u+J checked on {bij} (J,v,beta,H) cases: identical hit sets")
    tv.report(); tm.report()

# ---------------------------------------------------------------- S5 intended use
def icbrt_floor(K):
    x = round(K ** (1 / 3))
    while x ** 3 > K: x -= 1
    while (x + 1) ** 3 <= K: x += 1
    return x

def S5():
    out("== S5 intended use: J = 2K, H = floor(K^(1/3)/10), radius 2 min(beta, K^(-1/3)) <= 1/(2H)")
    bad = []
    for K in range(1, 2_000_001):
        H = icbrt_floor(K // 1000) if K >= 1000 else 0     # largest H with (10H)^3 <= K
        assert 1000 * H ** 3 <= K < 1000 * (H + 1) ** 3
        if K >= 8000 and H < 2: bad.append(("H<2", K))
        if H >= 1 and (4 * H) ** 3 > K: bad.append(("4H > K^(1/3)", K))
        if K < 8000 and H >= 2: bad.append(("H>=2 below 8000", K))
    out(f"   K = 1..2,000,000: H >= 2 iff K >= 8000; (4H)^3 <= K whenever H >= 1; violations: {bad[:5]}")
    out("   K < 1000 gives H = 0, outside vertex_count (0 < H); 1000 <= K < 8000 gives H = 1.")
    # per-v bound against K^(2/3), worst case over |v| in [K/3, 2K) and beta in (K^(-1/3), 1]
    out("-- B(4K+1, H, 4K, 2 beta/(3|v|)) / K^(2/3), maximised over beta in (K^(-1/3),1], |v| in [K/3, 2K)")
    for K in (8000, 32768, 262144, 2**21, 10**9, 10**12, 10**15):
        c = icbrt_floor(K); H = icbrt_floor(K // 1000)
        worst = D(0); arg = None
        for beta in [Q(1, c) * Q(1001, 1000), Q(1, 10), Q(1, 2), Q(1)]:
            for v in (Q(K, 3), Q(K), Q(2 * K)):
                B = cost(4 * K + 1, H, 4 * K, 2 * beta / (3 * v))
                rr = B / (D(K) ** (D(2) / 3))
                if rr > worst: worst, arg = rr, (beta, v)
        out(f"   K={K} H={H}: max ratio {worst:.3f} at beta={arg[0]}, |v|={arg[1]}")
    # actual counts per v at perfect cubes, exact (3) with closed <= and delta = min(beta, K^(-1/3))
    out("-- exact counts per v of (u,v) in the shell, vertex in [1/4,1], ||beta u^2/(3v)|| <= 2 delta")
    for K in (8000, 32768):
        c = icbrt_floor(K); H = icbrt_floor(K // 1000)
        for beta in (Q(1), Q(1, 2), Q(3, c)):
            delta = min(beta, Q(1, c))
            assert 2 * delta <= Q(1, 2 * H)
            for v in (K // 3 + 1, -(K // 2), K, -(2 * K - 1)):
                cnt = 0; full = 0
                for u in range(-2 * K, 2 * K + 1):
                    x = beta * u * u / (3 * v)
                    if near(2 * delta, x):
                        full += 1
                        if K <= max(abs(u), abs(v)) < 2 * K and Q(1, 4) <= Q(-u, 3 * v) <= 1:
                            cnt += 1
                B = cost(4 * K + 1, H, 4 * K, 2 * beta / (3 * abs(v)))
                out(f"   K={K} H={H} beta={beta} v={v}: counted={cnt} all |u|<=2K hits={full} "
                    f"B={B:.1f} K^(2/3)={c*c} {'ok' if full <= B else 'FAIL'}")

def S6():
    out("== S6 cancellation on complete progressions x_i = i/n + c: A_h = 0 unless n | h")
    worst = D(0); arg = None; ncase = 0; nonzero = []
    for n in (1, 2, 3, 5, 8, 16, 50, 101, 300):
        for c in (Q(0), Q(-2), Q(1, 5 * n), Q(-13, 7)):
            xs = [Q(i, n) + c for i in range(n)]
            A, _ = moments(xs, 120)
            for h in range(1, 120):
                ncase += 1
                a = nrm(A[h])
                if h % n:
                    if a > worst: worst, arg = a, (n, c, h)
                else:
                    if abs(a - n) > TOL: nonzero.append((n, c, h, a))
    out(f"   {ncase} (n,c,h) cases; max |A_h| with n not dividing h: {worst:.3e} at {arg}; "
        f"|A_h| = n when n | h: {'all' if not nonzero else nonzero[:3]}")

if __name__ == "__main__":
    which = sys.argv[1:] or ["S1", "S2", "S3", "S4", "S5"]
    for w in which:
        globals()[w]()
    out("DONE " + " ".join(which))
