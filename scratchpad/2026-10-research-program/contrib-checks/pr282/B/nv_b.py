"""Referee B, PR 282: own checks of the near-vertex estimates from C4.37 section 2.3.
Exact rationals (fractions) for every hypothesis, cut and count; exponential sums with
decimal arithmetic at 90 significant digits (per-term error below 1e-80, stated in the output).
Standard library only. Usage: python3 nv_b.py [smoke]"""
import sys, random
from fractions import Fraction as F
from decimal import Decimal as D, getcontext
from math import isqrt

getcontext().prec = 90
SMOKE = len(sys.argv) > 1 and sys.argv[1] == "smoke"
CASE_CAP = 120000         # size limit: samples per case
TOTAL_CAP = 9_000_000     # size limit: total evaluated terms
used = 0
TERM_ERR = D("1e-80")     # stated per-term error bound


def machin_pi(digits=100):
    scale = 10 ** (digits + 10)
    def at(x):
        tot, term, x2, n, sg = 0, scale // x, x * x, 1, 1
        while term:
            tot += sg * (term // n); term //= x2; n += 2; sg = -sg
        return tot
    return D(4 * (4 * at(5) - at(239))) / D(scale)


PI = machin_pi(); TWO_PI = 2 * PI; H = D(2).sqrt() / 2
OCT = [(D(1), D(0)), (H, H), (D(0), D(1)), (-H, H), (D(-1), D(0)), (-H, -H), (D(0), D(-1)), (H, -H)]
EPS = D(10) ** -88


def cossin(th):
    th2 = th * th; c = D(1); s = th; tc = D(1); ts = th; n = 1
    while True:
        tc = -tc * th2 / ((2 * n - 1) * (2 * n)); ts = -ts * th2 / ((2 * n) * (2 * n + 1))
        c += tc; s += ts; n += 1
        if abs(tc) < EPS and abs(ts) < EPS:
            return c, s


def ew(x):
    """e(x) = exp(2 pi i x) for rational x: exact reduction mod 1/8, Taylor on |theta| <= pi/8."""
    f = F(x.numerator % x.denominator, x.denominator)
    k = (16 * f.numerator + f.denominator) // (2 * f.denominator)
    r = f - F(k, 8)
    c, s = cossin(TWO_PI * D(r.numerator) / D(r.denominator))
    ck, sk = OCT[k % 8]
    return c * ck - s * sk, s * ck + c * sk


def fl(x): return x.numerator // x.denominator
def ce(x): return -((-x.numerator) // x.denominator)
def dist(x): return min(x - fl(x), ce(x) - x)
def mod(re, im): return (re * re + im * im).sqrt()
def dd(q): return D(q.numerator) / D(q.denominator)
def sqfloor(q, den=10 ** 6):
    """largest m/den with (m/den)^2 <= q (exact)"""
    return F(isqrt(fl(q * den * den)), den)


class Grid:
    """samples t_j = (j + xi)/N for j in [j0, j1], phase R(u t^2 + v t^3); prefix sums."""
    def __init__(s, R, N, xi, u, v, j0, j1):
        global used
        n = j1 - j0 + 1
        if n > CASE_CAP or used + max(n, 0) > TOTAL_CAP:
            raise OverflowError("size cap")
        used += max(n, 0)
        s.R, s.N, s.xi, s.u, s.v, s.j0, s.j1 = R, N, xi, u, v, j0, j1
        s.pre = [(D(0), D(0))]
        re = im = D(0)
        for j in range(j0, j1 + 1):
            t = (j + xi) / N
            a, b = ew(R * (u * t * t + v * t * t * t))
            re += a; im += b; s.pre.append((re, im))

    def t(s, j): return (j + s.xi) / s.N

    def sumabs(s, i, k):
        """|sum_{i<=j<=k}|, empty if k < i; returns (modulus, number of terms)"""
        i = max(i, s.j0); k = min(k, s.j1)
        if k < i: return D(0), 0
        a = s.pre[k - s.j0 + 1]; b = s.pre[i - s.j0]
        return mod(a[0] - b[0], a[1] - b[1]), k - i + 1


def close_range(N, xi, c, rad):
    return ce(N * (c - rad) - xi), fl(N * (c + rad) - xi)


def subsets(g, c, extra=()):
    """consecutive index sets inside [j0, j1]: full, the two sides of c, a grid of sub-intervals"""
    j0, j1 = g.j0, g.j1
    if j1 < j0: return [(j0, j1)]
    jc = fl(g.N * c - g.xi)            # last index with t_j <= c
    pts = {j0, j1, jc, jc + 1, min(max(jc, j0), j1)} | set(extra)
    n = j1 - j0
    for q in range(17): pts.add(j0 + (n * q) // 16)
    pts = sorted(p for p in pts if j0 <= p <= j1)
    out = [(j0, j1), (j0, min(jc, j1)), (max(jc + 1, j0), j1), (j0, j0 - 1), (j0, j0)]
    for x in range(len(pts)):
        for y in range(x, len(pts)): out.append((pts[x], pts[y]))
    return out


class Track:
    def __init__(s, name): s.name, s.n, s.sums, s.samples, s.worst, s.minmarg, s.fail = name, 0, 0, 0, None, None, []
    def add(s, val, bound, info, nterms):
        s.sums += 1
        r = val / bound
        if s.worst is None or r > s.worst[0]: s.worst = (r, val, bound, info)
        m = bound - val
        if s.minmarg is None or m < s.minmarg[0]: s.minmarg = (m, val, bound, info)
        if val > bound + nterms * TERM_ERR * 2: s.fail.append((r, info))
    def report(s):
        print(f"[{s.name}] cases {s.n}, sums {s.sums}, samples {s.samples}, failures {len(s.fail)}")
        if s.worst:
            r, val, b, info = s.worst
            print(f"   largest |sum|/bound = {r:.20E} (|sum| {val:.15E}, bound {b:.15E}) at {info}")
            m, val, b, info = s.minmarg
            print(f"   smallest margin bound-|sum| = {m:.15E} at {info}")
        for r, info in s.fail[:3]: print(f"   FAIL ratio {r:.6E} at {info}")


rng = random.Random(282)
def rq(lo, hi, den=97): return F(rng.randint(int(lo * den), int(hi * den)), den)


# ---------- 1. exact identities ----------
def identities():
    bad = 0
    for _ in range(300 if SMOKE else 3000):
        u = rng.randint(-200, 200); v = rng.choice([x for x in range(-90, 91) if x])
        R = rq(F(1, 50), 50); N = rq(F(1, 10), 500); xi = rq(-30, 30); j = rng.randint(-500, 500)
        beta = R / N; t = (j + xi) / N; c = F(-u, 3 * v); X = beta * u * u / (3 * v)
        f = lambda jj: R * (u * ((jj + xi) / N) ** 2 + v * ((jj + xi) / N) ** 3)
        h = F(1, 3)
        dj = (f(j + h) - f(j - h)) / (2 * h) - R * v * h * h / N ** 3   # exact index derivative of a cubic
        sp = beta * (2 * u * t + 3 * v * t * t)
        bad += dj != sp
        bad += sp != -X + 3 * beta * v * (t - c) ** 2
        bad += 2 * u + 6 * v * t != 6 * v * (t - c)
        bad += (sp - (-X)) * v < 0          # sign of the difference = sign of v (or zero)
        bad += (beta * (2 * u * c + 3 * v * c * c)) != -X
    print(f"[identities] index derivative = beta(2ut+3vt^2) = -X + 3 beta v (t-c)^2, bend = 6v(t-c),"
          f" sign(v), value -X at c: failures {bad}")


# ---------- 2. implied hypotheses ----------
def implied():
    bad = cnt = 0
    Ks = [F(k) for k in range(1, 41 if SMOKE else 97)] + [F(k, 2) for k in range(1, 40, 2)] + [F(7, 3), F(13, 5)]
    for K in Ks:
        M = 2 * K
        for v in range(-fl(M) - 1, fl(M) + 2):
            if v == 0: continue
            for u in range(-fl(M) - 1, fl(M) + 2):
                m = max(abs(u), abs(v))
                if not (K <= m < 2 * K): continue
                c = F(-u, 3 * v)
                if not (F(1, 4) <= c <= 1): continue
                cnt += 1
                bad += not (K <= 3 * abs(v) and abs(v) <= 2 * K)
    print(f"[implied] shell + vertex in [1/4,1] => K <= 3|v| and |v| <= 2K: {cnt} pairs, failures {bad}")
    # x - w <= c <= x + 2w puts every sample of [x, x+w) within 2w of c (exact, random)
    bad = 0
    for _ in range(2000):
        N = rq(F(1, 5), 300); xi = rq(-20, 20); w = rq(F(1, 300), 2); c = rq(0, 2)
        x = c - 2 * w + rng.choice([0, 1, F(1, 2), 3 * w, F(rng.randint(0, 300), 100) * w])
        if not (x - w <= c <= x + 2 * w): continue
        for j in range(ce(N * x - xi), ce(N * (x + w) - xi)):
            t = (j + xi) / N; bad += abs(t - c) > 2 * w
    print(f"[implied] x-w <= c <= x+2w => |t_j - c| <= 2w for t_j in [x, x+w): failures {bad}")


# ---------- 3. window count ----------
def window():
    bad = half_bad = strict = mut = cases = big = 0
    for q in range(600 if SMOKE else 6000):
        N = rq(F(1, 3), 200, 61); xi = rq(-50, 50, 13); w = rq(F(1, 400), 3, 37); x = rq(-2, 2, 29)
        if q % 4 == 1: w = F(rng.randint(1, 40), 1) / N          # Nw integer
        if q % 4 == 2: x = (rng.randint(-50, 50) + xi) / N        # x on a sample
        if q % 4 == 3: x = (rng.randint(-50, 50) + xi) / N - w    # x + w on a sample
        if w <= 0: continue
        lo, hi = ce(N * x - xi), ce(N * (x + w) - xi)
        brute = [j for j in range(lo - 3, hi + 3) if x <= (j + xi) / N < x + w]
        cases += 1
        bad += brute != list(range(lo, hi))
        n = len(brute)
        strict += not (abs(n - N * w) < 1)
        if N * w >= 2:
            big += 1; half_bad += not (2 * n >= N * w); mut += not (n >= N * w)
    print(f"[window] {cases} rational cases (Nw integer, x on a sample, x+w on a sample included):"
          f" index set = [ceil(Nx-xi), ceil(N(x+w)-xi)) failures {bad}; |count-Nw|<1 failures {strict};"
          f" count >= Nw/2 (Nw>=2, {big} cases) failures {half_bad}; MUTANT count >= Nw fails in {mut} cases")


# ---------- 4. off_resonance ----------
T_off = Track("off_resonance |sum_s| <= 4/(pi delta)")
T_side = Track("each side (t<=c, t>c) <= 2/(pi delta) [C4.72 per side]")
T_mut1 = Track("MUTANT one side only: |sum_s| <= 2/(pi delta)")
deg = {"empty s": 0, "one sample": 0, "sample at vertex": 0, "vertex outside span": 0,
       "empty side": 0, "sample at |t-c|=2w": 0, "equality 24bKw^2=delta": 0}


def off_case(u, v, K, beta, delta, w, N, xi, info, track=True, tracks=None):
    tracks = tracks or (T_off, T_side, T_mut1)
    X = beta * u * u / (3 * v); c = F(-u, 3 * v); R = beta * N
    assert v != 0 and abs(v) <= 2 * K and delta > 0 and 24 * beta * K * w * w <= delta
    assert dist(X) > 2 * delta, "resonant"
    assert delta < F(1, 4)
    j0, j1 = close_range(N, xi, c, 2 * w)
    g = Grid(R, N, xi, u, v, j0, j1)
    # exact strip check: speed monotone on each side, extremes at side ends and at c
    z = fl(-X)
    for j in (j0, j1):
        if j0 <= j1:
            t = g.t(j); sp = beta * (2 * u * t + 3 * v * t * t)
            assert z + delta <= sp <= z + 1 - delta, "strip"
    assert z + 2 * delta < -X < z + 1 - 2 * delta
    tracks[0].n += 1; tracks[0].samples += max(0, j1 - j0 + 1)
    bound = 4 / (PI * dd(delta)); half = 2 / (PI * dd(delta))
    jc = fl(N * c - xi)
    if 24 * beta * K * w * w == delta: deg["equality 24bKw^2=delta"] += 1
    for (i, k) in subsets(g, c):
        val, n = g.sumabs(i, k)
        tracks[0].add(val, bound, info + f" s=[{i},{k}]", n)
        tracks[2].add(val, half, info + f" s=[{i},{k}]", n)
        deg["empty s"] += n == 0; deg["one sample"] += n == 1
        if n and (g.t(i) > c or g.t(min(k, j1)) <= c): deg["vertex outside span"] += 1
        if n and (min(k, j1) <= jc or i > jc): deg["empty side"] += 1
        if n and any(g.t(j) == c for j in (i, min(k, j1))): deg["sample at vertex"] += 1
        if n and any(abs(g.t(j) - c) == 2 * w for j in (i, min(k, j1))): deg["sample at |t-c|=2w"] += 1
        a, na = g.sumabs(i, min(k, jc)); b, nb = g.sumabs(max(i, jc + 1), k)
        tracks[1].add(a, half, info + f" left of [{i},{k}]", na)
        tracks[1].add(b, half, info + f" right of [{i},{k}]", nb)
    return g


def beta_for(u, v, X): return F(3 * v) * X / (u * u)


def off_family():
    # (a) random record-like and general cases
    nrand = 30 if SMOKE else 400
    done = tries = 0
    while done < nrand and tries < 20 * nrand and used < 0.6 * TOTAL_CAP:
        tries += 1
        v = rng.choice([x for x in range(-40, 41) if x])
        if rng.random() < 0.7:
            u = -(1 if v > 0 else -1) * rng.randint(ce(F(3 * abs(v), 4)), 3 * abs(v))
        else:
            u = rng.choice([x for x in range(-120, 121) if x])
        K = F(abs(v), 2) * rng.choice([1, 1, F(3, 2), 3, 7])
        beta = rng.choice([F(1, rng.randint(1, 300)), rq(F(1, 100), 1), rq(1, 3)])
        delta = rng.choice([rq(F(1, 400), F(1, 4) - F(1, 400)), min(beta, F(1, rng.randint(1, 30)))])
        if delta >= F(1, 4): continue
        X = beta * u * u / (3 * v)
        if dist(X) <= 2 * delta: continue
        w = sqfloor(delta / (24 * beta * K))
        if rng.random() < 0.3: w = w * rq(F(1, 10), 1)
        if w <= 0: continue
        target = rng.choice([1, 3, 20, 100, 600, 2500])
        N = F(max(1, round(target * 1000 / (4 * w))), 1000)
        xi = rq(-40, 40, 7)
        if rng.random() < 0.2: xi = N * F(-u, 3 * v) - rng.randint(-5, 5)        # a sample at the vertex
        if rng.random() < 0.1: xi = N * (F(-u, 3 * v) + 2 * w) - rng.randint(0, 3)  # a sample at distance 2w
        try:
            off_case(u, v, K, beta, delta, w, N, xi, f"rand u={u} v={v} K={K} beta={beta} delta={delta} w={w} N={N} xi={xi}")
            done += 1
        except OverflowError:
            continue
    # (a') exact equality 24 beta K w^2 = delta: w chosen first
    for q in range(8 if SMOKE else 60):
        v = rng.choice([x for x in range(-30, 31) if x]); u = -(1 if v > 0 else -1) * rng.randint(ce(F(3 * abs(v), 4)), 3 * abs(v))
        K = F(abs(v), 2) * rng.choice([1, 2]); beta = F(1, rng.randint(1, 200)); w = F(1, rng.randint(5, 400))
        delta = 24 * beta * K * w * w
        if not (0 < delta < F(1, 4)) or dist(beta * u * u / (3 * v)) <= 2 * delta: continue
        N = F(rng.randint(1, 3000), 1) / w / 4
        try:
            off_case(u, v, K, beta, delta, w, N, rq(-20, 20, 9), f"equality u={u} v={v} K={K} beta={beta} w={w} delta={delta} N={N}")
        except OverflowError:
            pass
    # (b) adversarial: X at distance 2delta+eps from an integer, both orientations, both signs, w maximal
    for delta in ([F(1, 8), F(1, 20)] if SMOKE else [F(1, 5), F(1, 8), F(1, 12), F(1, 20), F(1, 40), F(1, 80)]):
        for eps in (F(1, 10 ** 4), delta / 10):
            for orient in (1, -1):
                for sv in (1, -1):
                    v = 10 * sv; u = -24 * sv; K = F(5)
                    mag = 3 + (2 * delta + eps) if orient > 0 else 4 - (2 * delta + eps)
                    X = sv * mag                      # sign of X = sign of v; derivative moves away (orient>0 for v>0) or toward
                    beta = beta_for(u, v, X)
                    if 24 * beta * K * F(1, 10 ** 8) > delta: continue
                    # exact equality w: delta/(24 beta K) a square? use floor sqrt with fine denominator
                    w = sqfloor(delta / (24 * beta * K), 10 ** 7)
                    for T in ([4, 16] if SMOKE else [1, 4, 16, 64, 256]):
                        n_target = int(T / delta)
                        N = F(max(1, round(n_target * 10 ** 4 / (4 * w))), 10 ** 4)
                        xi = F(rng.randint(-999, 999), 101)
                        try:
                            off_case(u, v, K, beta, delta, w, N, xi,
                                     f"adv delta={delta} eps={eps} orient={orient} v={v} u={u} beta={beta} w={w} N={N} xi={xi}")
                        except OverflowError:
                            pass


# ---------- 5. mutants of off_resonance ----------
def off_mutants():
    out = []
    # M1: 24 beta K w^2 <= delta dropped (w enlarged)
    u, v, K = -24, 10, F(5)
    delta = F(1, 16); X = F(7, 2)                         # ||X|| = 1/2 > 2 delta
    beta = beta_for(u, v, X); c = F(-u, 3 * v)
    wmax = sqfloor(delta / (24 * beta * K))
    best = (D(0), None)
    for lam in ([1, 4, 16] if SMOKE else [1, 2, 4, 8, 16, 32]):
        w = wmax * lam
        for N in ([F(2000)] if SMOKE else [F(2000), F(8000), F(20000)]):
            j0, j1 = close_range(N, F(0), c, 2 * w)
            if j1 - j0 + 1 > CASE_CAP: continue
            g = Grid(beta * N, N, F(0), u, v, j0, j1)
            for (i, k) in subsets(g, c):
                val, n = g.sumabs(i, k)
                r = val / (4 / (PI * dd(delta)))
                if r > best[0]: best = (r, f"w={lam}*wmax N={N} s=[{i},{k}] (24bKw^2/delta={24*beta*K*w*w/delta})")
    out.append(f"[mutant M1: 24 beta K w^2 <= delta dropped] largest |sum|/(4/(pi delta)) = {best[0]:.15E} at {best[1]}"
               f" -> {'FAILS (as it must)' if best[0] > 1 else 'does not fail: ROOM'}")
    # M2: (3) holding (X integer, and ||X|| = 2 delta exactly) with the off conclusion
    best = (D(0), None)
    for X, tag in ((F(3), "X integer"), (F(3) + 2 * F(1, 40), "||X|| = 2delta (equality in (3))")):
        delta = F(1, 40)
        beta = beta_for(u, v, X)
        w = sqfloor(delta / (24 * beta * K))
        for N in ([F(500)] if SMOKE else [F(200), F(1000), F(5000), F(20000)]):
            j0, j1 = close_range(N, F(0), c, 2 * w)
            if j1 - j0 + 1 > CASE_CAP: continue
            g = Grid(beta * N, N, F(0), u, v, j0, j1)
            for (i, k) in subsets(g, c):
                val, n = g.sumabs(i, k)
                r = val / (4 / (PI * dd(delta)))
                if r > best[0]: best = (r, f"{tag} N={N} w={w} s=[{i},{k}]")
    out.append(f"[mutant M2: (3) holds, off conclusion kept] largest ratio {best[0]:.15E} at {best[1]}"
               f" -> {'FAILS' if best[0] > 1 else 'does not fail: ROOM'}")
    # M3: samples farther than 2w from c (s extended to radius rho*w), separation hypothesis kept at 2w
    best = (D(0), None)
    delta = F(1, 16); X = F(7, 2); beta = beta_for(u, v, X)
    w = sqfloor(delta / (24 * beta * K))
    for rho in ([4, 8] if SMOKE else [3, 4, 6, 8, 12]):
        for N in ([F(4000)] if SMOKE else [F(4000), F(20000)]):
            j0, j1 = close_range(N, F(0), c, rho * w)
            if j1 - j0 + 1 > CASE_CAP: continue
            g = Grid(beta * N, N, F(0), u, v, j0, j1)
            for (i, k) in subsets(g, c):
                val, n = g.sumabs(i, k)
                r = val / (4 / (PI * dd(delta)))
                if r > best[0]: best = (r, f"radius {rho}w N={N} s=[{i},{k}]")
    out.append(f"[mutant M3: samples up to rho*w from c] largest ratio {best[0]:.15E} at {best[1]}"
               f" -> {'FAILS' if best[0] > 1 else 'does not fail: ROOM'}")
    # large delta: no non-resonant X exists for delta >= 1/4
    bad = sum(dist(F(p, 97)) > 2 * F(1, 4) for p in range(-500, 500))
    out.append(f"[large delta] delta = 1/4: ||X|| > 2 delta for {bad} of 1000 rational X (must be 0: hypothesis set empty)")
    for line in out: print(line)


# ---------- 6. cubic ----------
T_cub = Track("cubic |sum_s| <= 1 + 28 N a")
T_cubc = Track("cubic constant needed: (|sum_s| - 1)/(N a) against 28")
T_cubc2 = Track("MUTANT cubic without the '1 +': |sum_s|/(N a) against 28")
T_band = Track("central band count <= 1 + 2Na (exact)")
T_outer = Track("each outer piece <= 13 N a (when Na >= 2)")
cdeg = {"Na<1 (radius below a mesh)": 0, "Na<=2 (short radius)": 0, "resonant (3)": 0, "equality in (3)": 0,
        "sample at |t-c|=a": 0, "sample at vertex": 0, "empty s": 0, "one sample": 0}


def cubic_case(u, v, K, a, beta, w, xi, info, delta3=None):
    R = 1 / (K * a ** 3); N = R / beta; c = F(-u, 3 * v); Na = N * a
    assert v != 0 and K <= 3 * abs(v) and abs(v) <= 2 * K and R * K * a ** 3 == 1 and 96 * beta * K * w * w <= 1
    if Na <= 2: assert 2 * w <= a          # the short-radius fact, exact
    j0, j1 = close_range(N, xi, c, 2 * w)
    g = Grid(R, N, xi, u, v, j0, j1)
    T_cub.n += 1; T_cub.samples += max(0, j1 - j0 + 1)
    X = beta * u * u / (3 * v)
    dlt = delta3 if delta3 is not None else min(beta, F(1, 1))
    if dist(X) <= 2 * dlt: cdeg["resonant (3)"] += 1
    if dist(X) == 2 * dlt: cdeg["equality in (3)"] += 1
    if Na < 1: cdeg["Na<1 (radius below a mesh)"] += 1
    if Na <= 2: cdeg["Na<=2 (short radius)"] += 1
    bound = 1 + 28 * dd(Na)
    # cut indices: left outer t < c - a, band, right outer t > c + a
    jl = ce(N * (c - a) - xi) - 1        # last index with t < c - a
    jr = fl(N * (c + a) - xi) + 1        # first index with t > c + a
    extra = [jl, jl + 1, jr - 1, jr]
    rad = [F(q, 40) * 2 * w for q in range(41)]
    sym = [close_range(N, xi, c, r) for r in rad]
    for (i, k) in subsets(g, c, extra) + sym:
        val, n = g.sumabs(i, k)
        T_cub.add(val, bound, info + f" s=[{i},{k}]", n)
        cdeg["empty s"] += n == 0; cdeg["one sample"] += n == 1
        if n:
            for j in (max(i, j0), min(k, j1)):
                cdeg["sample at |t-c|=a"] += abs(g.t(j) - c) == a
                cdeg["sample at vertex"] += g.t(j) == c
            if n >= 1:
                T_cubc.add(max(val - 1, D(0)) / dd(Na), D(28), info + f" s=[{i},{k}]", 0)
                T_cubc2.add(val / dd(Na), D(28), info + f" s=[{i},{k}]", 0)
        # pieces, exact counts
        lo, hi = max(i, j0), min(k, j1)
        bl, bh = max(lo, jl + 1), min(hi, jr - 1)
        nb = max(0, bh - bl + 1)
        T_band.add(D(nb), 1 + 2 * dd(Na), info, 0)
        if bl <= bh: assert all(abs(g.t(j) - c) <= a for j in (bl, bh))
        if Na >= 2:
            a1, n1 = g.sumabs(lo, min(hi, jl)); a2, n2 = g.sumabs(max(lo, jr), hi)
            T_outer.add(a1, 13 * dd(Na), info + " left outer", n1); T_outer.add(a2, 13 * dd(Na), info + " right outer", n2)
    return g


def cubic_family():
    # (a) resonant adversarial: X integer, Na over a range, w from maximal downwards
    Nas = [F(1, 3), F(1), F(2), F(3), F(5), F(8), F(13), F(20), F(40), F(100), F(300), F(1000), F(3000)]
    if SMOKE: Nas = [F(1, 3), F(3), F(20)]
    for Na in Nas:
        for sv in (1, -1):
            v = 6 * sv; u = -12 * sv; K = F(18)           # K <= 3|v| = 18, |v| <= 2K; c = 2/3
            for m in (1, 2):
                X = sv * m; beta = beta_for(u, v, F(X))
                if beta > 1: continue
                # choose a with N a = Na: N = R/beta = 1/(beta K a^3) -> Na = 1/(beta K a^2)
                a2 = 1 / (beta * K * Na)
                # need a rational: scale Na slightly so that a2 is a rational square
                a = sqfloor(a2, 10 ** 6)
                if a <= 0: continue
                wmax = sqfloor(1 / (96 * beta * K), 10 ** 6)
                for wf in ([1] if SMOKE else [1, F(1, 2), F(1, 4)]):
                    w = wmax * wf
                    xi = F(rng.randint(-999, 999), 103)
                    try:
                        cubic_case(u, v, K, a, beta, w, xi, f"res Na~{Na} v={v} u={u} X={X} beta={beta} a={a} w={w} xi={xi}")
                    except OverflowError:
                        pass
    # (b) random cases (resonant or not), both signs, short radii, samples at the cuts
    nrand = 30 if SMOKE else 400
    done = tries = 0
    while done < nrand and tries < 50 * nrand and used < 0.85 * TOTAL_CAP:
        tries += 1
        v = rng.choice([x for x in range(-30, 31) if x])
        u = rng.choice([x for x in range(-90, 91) if x])
        K = F(abs(v)) * rng.choice([F(1, 2), F(1), F(2), F(3)])
        if not (K <= 3 * abs(v) and abs(v) <= 2 * K): continue
        a = rq(F(1, 2000), F(1, 5), 991)
        if a <= 0: continue
        beta = rng.choice([F(1, rng.randint(1, 400)), rq(F(1, 50), 2)])
        if beta <= 0: continue
        R = 1 / (K * a ** 3); N = R / beta
        wmax = sqfloor(1 / (96 * beta * K), 10 ** 6)
        w = wmax * rng.choice([1, 1, F(1, 2), F(1, 10)])
        if w <= 0: continue
        c = F(-u, 3 * v)
        xi = rq(-60, 60, 11)
        r = rng.random()
        if r < 0.2: xi = N * c - rng.randint(-4, 4)                 # sample at the vertex
        elif r < 0.4: xi = N * (c + a) - rng.randint(-4, 4)         # sample at the central boundary
        elif r < 0.5: xi = N * (c - a) - rng.randint(-4, 4)
        try:
            cubic_case(u, v, K, a, beta, w, xi, f"rand u={u} v={v} K={K} a={a} beta={beta} w={w} xi={xi}")
            done += 1
        except OverflowError:
            continue
    # (b') exact equality 96 beta K w^2 = 1: beta = 1/(96 K w^2)
    for q in range(6 if SMOKE else 40):
        v = rng.choice([x for x in range(-20, 21) if x]); u = rng.choice([x for x in range(-60, 61) if x])
        K = F(abs(v)); w = F(1, rng.randint(3, 60)); beta = 1 / (96 * K * w * w)
        a = F(1, rng.randint(2, 300))
        try:
            cubic_case(u, v, K, a, beta, w, rq(-9, 9, 5), f"equality96 u={u} v={v} K={K} w={w} beta={beta} a={a}")
        except OverflowError:
            pass
    # (c) equality in (3) with delta = min(beta, K^(-1/3)) at K a cube
    for sv in (1, -1):
        v = 4 * sv; u = -9 * sv; K = F(8)                   # c = 3/4; K <= 12, |v| <= 16
        # |X| = (27/4) beta; beta = 4/19 gives |X| = 1 + 2 beta, delta = min(beta, 8^(-1/3)) = beta: ||X|| = 2 delta exactly
        beta = F(4, 19); X = beta * u * u / (3 * v)
        assert dist(X) == 2 * min(beta, F(1, 2))
        for a in (F(1, 50), F(1, 400)):
            w = sqfloor(1 / (96 * beta * K), 10 ** 6)
            try:
                cubic_case(u, v, K, a, beta, w, F(3, 7), f"equality-in-(3) v={v} beta={beta} X={X} a={a}",
                           delta3=min(beta, F(1, 2)))
            except OverflowError:
                pass


def cubic_mutants():
    # M4: 96 beta K w^2 <= 1 dropped. N = 1, xi = 0, R integer: every term is 1.
    u, v, K = -3, 1, F(1); R = F(1); N = F(1); a = F(1)   # R K a^3 = 1, c = 1
    out = []
    for w in (F(1, 10), F(1), F(10)):
        j0, j1 = close_range(N, F(0), F(1), 2 * w)
        g = Grid(R, N, F(0), u, v, j0, j1)
        val, n = g.sumabs(j0, j1)
        out.append(f"   w={w}: 96 beta K w^2 = {96*R/N*K*w*w}, |sum| = {val:.6E} over {n} samples, bound 1+28Na = {1+28*N*a}")
    print("[mutant M4: 96 beta K w^2 <= 1 dropped]  (N=1, R=1, u=-3, v=1, K=1, a=1)")
    for l in out: print(l)
    # M5: band count without the '+1': one sample in a band of radius a < 1/(2N)
    N = F(10); a = F(1, 40); xi = F(0); c = F(1, 2)
    cnt = sum(1 for j in range(-10, 30) if abs((j + xi) / N - c) <= a)
    print(f"[mutant M5: band count <= 2Na] N={N} a={a} c={c}: band holds {cnt} sample(s), 2Na = {2*N*a}"
          f" -> {'FAILS' if cnt > 2 * N * a else 'ROOM'}")


# ---------- 7. near_off and near_cubic ----------
T_noff = Track("near_off |S_J| <= 4d/(Rw)")
T_ncub = Track("near_cubic |S_J| <= 57a/w")
T_nmut = Track("MUTANT near_cubic with 28/57 -> |S_J| <= 2a/w")
ndeg = {"c in J": 0, "c left of J (x-w<=c<x)": 0, "c right of J": 0, "c at x-w": 0, "c at x+2w": 0}


def near_xs(c, w):
    return [c - 2 * w, c - 2 * w + w / 7, c - w, c - w / 3, c, c + w / 2, c + w]


def window_sum(R, N, xi, u, v, x, w):
    lo, hi = ce(N * x - xi), ce(N * (x + w) - xi)
    g = Grid(R, N, xi, u, v, lo, hi - 1)
    val, n = g.sumabs(lo, hi - 1)
    assert n == hi - lo and n >= 1 and 2 * n >= N * w
    return val / n, n


def near_family():
    cases = 0
    Ks = [1, 2, 4, 8, 16, 27, 64, 125] if not SMOKE else [8, 27]
    for K in Ks:
        d = round(K ** (1 / 3))
        if d ** 3 != K: d = F(ce(F(K ** (1 / 3)) * 100), 100)   # rational d >= K^(1/3) for non-cubes (any d >= 1 allowed)
        Kf = F(K)
        pairs = []
        for v in range(-2 * K + 1, 2 * K):
            if v == 0: continue
            for u in range(-2 * K + 1, 2 * K):
                if K <= max(abs(u), abs(v)) < 2 * K and F(1, 4) <= F(-u, 3 * v) <= 1: pairs.append((u, v))
        rng.shuffle(pairs)
        for (u, v) in pairs[: (3 if SMOKE else 10)]:
            c = F(-u, 3 * v)
            for beta in (F(1, 7), F(1, 40), F(1, 300), F(1)):
                delta = min(beta, F(1, d)); X = beta * u * u / (3 * v)
                w = sqfloor(delta / (24 * beta * Kf), 10 ** 6)
                if w <= 0: continue
                N = F(max(2, ce(F(2) / w * rng.choice([1, 3, 10, 100]))))
                R = beta * N
                if N * w < 2: N = ce(2 / w); R = beta * N
                xi = rq(-30, 30, 7)
                if dist(X) > 2 * delta:
                    for x in near_xs(c, w):
                        try:
                            val, n = window_sum(R, N, xi, u, v, x, w)
                        except OverflowError:
                            continue
                        T_noff.n += 1; T_noff.samples += n
                        T_noff.add(val, 4 * dd(F(d)) / dd(R * w), f"K={K} u={u} v={v} beta={beta} w={w} N={N} xi={xi} x=c+{(x-c)/w}w n={n}", n)
                        ndeg["c in J"] += x <= c < x + w; ndeg["c left of J (x-w<=c<x)"] += c < x
                        ndeg["c right of J"] += c >= x + w; ndeg["c at x-w"] += c == x - w; ndeg["c at x+2w"] += c == x + 2 * w
                # near_cubic: a with R K a^3 = 1 needs R = 1/(K a^3); choose a, then N = R/beta
                for a in (F(1, 20), F(1, 60), F(1, 200)):
                    Rc = 1 / (Kf * a ** 3); Nc = Rc / beta
                    wc = sqfloor(1 / (96 * beta * Kf), 10 ** 6)
                    if Nc * wc < 2: continue
                    for x in near_xs(c, wc)[:: (3 if SMOKE else 1)]:
                        try:
                            val, n = window_sum(Rc, Nc, xi, u, v, x, wc)
                        except OverflowError:
                            continue
                        T_ncub.n += 1; T_ncub.samples += n
                        info = f"K={K} u={u} v={v} beta={beta} a={a} w={wc} N={Nc} x=c+{(x-c)/wc}w n={n} Na={float(Nc*a):.3g}"
                        T_ncub.add(val, 57 * dd(a) / dd(wc), info, n)
                        T_nmut.add(val, 2 * dd(a) / dd(wc), info, n)
    # resonant near_cubic: X integer
    for sv in (1, -1):
        v = 6 * sv; u = -12 * sv; Kf = F(8)
        beta = beta_for(u, v, F(sv))
        for a in (F(1, 20), F(1, 100), F(1, 400)):
            Rc = 1 / (Kf * a ** 3); Nc = Rc / beta; wc = sqfloor(1 / (96 * beta * Kf), 10 ** 6)
            if Nc * wc < 2: continue
            c = F(-u, 3 * v)
            for x in near_xs(c, wc):
                try:
                    val, n = window_sum(Rc, Nc, F(0), u, v, x, wc)
                except OverflowError:
                    continue
                info = f"resonant v={v} beta={beta} a={a} w={wc} N={Nc} x=c+{(x-c)/wc}w n={n}"
                T_ncub.n += 1; T_ncub.samples += n
                T_ncub.add(val, 57 * dd(a) / dd(wc), info, n); T_nmut.add(val, 2 * dd(a) / dd(wc), info, n)


if __name__ == "__main__":
    print(f"precision: decimal, 90 significant digits; per-term error < {TERM_ERR}; sums of n terms within n*{TERM_ERR}"
          f"; pi from Machin (error < 1e-95). Caps: {CASE_CAP} samples per case, {TOTAL_CAP} terms total.")
    identities(); implied(); window()
    off_family()
    for t in (T_off, T_side, T_mut1): t.report()
    print("[off degenerate counts]", deg)
    off_mutants()
    cubic_family()
    for t in (T_cub, T_cubc, T_cubc2, T_band, T_outer): t.report()
    print("[cubic degenerate counts]", cdeg)
    cubic_mutants()
    near_family()
    for t in (T_noff, T_ncub, T_nmut): t.report()
    print("[near positions of c]", ndeg)
    print(f"terms evaluated: {used}")
    print("DONE")
