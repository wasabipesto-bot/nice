#!/usr/bin/env python3
# Referee B, pull request 274: own checks of the first estimate of C4.37 TRANSFER.md 2.1, written from the
# record and from the classical Kuzmin-Landau summation by parts (not from the contributed check.py).
# Hypotheses are checked in exact rationals (fractions). Sums: decimal arithmetic, 70 significant digits,
# own pi (Machin) and own cos/sin series after an exact quarter-turn reduction.
# Error: each e(x) has error < 1e-64 (series tail < 1e-72, about 60 roundings of 1e-70 relative); a sum of
# n <= 256 terms then has error < 1e-61, and every modulus and cotangent below is good to 1e-60. Differences
# of absolute value <= 1e-50 are reported as equality.
import random, sys, time
from fractions import Fraction as Q
from decimal import Decimal as D, getcontext

getcontext().prec = 70
MAXN = 256            # size limit: no sum longer than this
MAXCALLS = 4_000_000  # size limit on fresh evaluations of e(x)
MAXCACHE = 200_000    # size limit on the cache of e(x)
TOL = D(10) ** -50
t_start = time.time()


def arctan_inv(k):
    x = D(1) / k
    x2, term, s, n, sign = x * x, x, x, 1, 1
    while term > D(10) ** -78:
        term *= x2
        n += 2
        sign = -sign
        s += sign * term / n
    return s


PI = 16 * arctan_inv(5) - 4 * arctan_inv(239)


def cs(th):
    assert abs(th) <= 2
    t2 = th * th
    c, s, tc, ts, n = D(1), th, D(1), th, 0
    while True:
        n += 2
        tc = -tc * t2 / ((n - 1) * n)
        ts = -ts * t2 / (n * (n + 1))
        c += tc
        s += ts
        if abs(tc) < D(10) ** -75 and abs(ts) < D(10) ** -75:
            return c, s


def dec(r):
    return D(r.numerator) / D(r.denominator)


calls = 0
cache = {}


def wave(x):
    """e(x) = exp(2 pi i x) for a rational x, as a pair of decimals."""
    global calls
    y = x - (x.numerator // x.denominator)
    if y in cache:
        return cache[y]
    calls += 1
    assert calls <= MAXCALLS
    k = round(4 * y)
    r = y - Q(k, 4)
    assert abs(r) <= Q(1, 8)
    c, s = cs(2 * PI * dec(r))
    k %= 4
    z = [(c, s), (-s, c), (-c, -s), (s, -c)][k]
    if len(cache) < MAXCACHE:
        cache[y] = z
    return z


def q(x):
    """cot(pi x) for rational 0 < x < 1."""
    assert 0 < x < 1
    if x > Q(1, 2):
        return -q(1 - x)
    c, s = cs(PI * dec(x))
    return c / s


def add(a, b): return (a[0] + b[0], a[1] + b[1])
def sub(a, b): return (a[0] - b[0], a[1] - b[1])
def mul(a, b): return (a[0] * b[0] - a[1] * b[1], a[0] * b[1] + a[1] * b[0])
def mod(a): return (a[0] * a[0] + a[1] * a[1]).sqrt()


ZERO, ONE = (D(0), D(0)), (D(1), D(0))


def direct(f):
    assert len(f) <= MAXN
    S = ZERO
    for x in f:
        S = add(S, wave(x))
    return S


stats = {}
VIOL = []


def note(label, **kw):
    st = stats.setdefault(label, {"count": 0})
    st["count"] += 1
    for k, v in kw.items():
        if k.startswith("min_"):
            if k not in st or v[0] < st[k][0]:
                st[k] = v
        elif k.startswith("max_"):
            if k not in st or v[0] > st[k][0]:
                st[k] = v
        else:
            st[k] = st.get(k, 0) + v


def hyp(f, a, delta):
    """Exact check of the hypotheses of first_difference with integer a."""
    assert 0 < delta <= Q(1, 2)
    x = [t - s for s, t in zip(f, f[1:])]
    ok_strip = all(a + delta <= t <= a + 1 - delta for t in x)
    up = all(x[j] <= x[j + 1] for j in range(len(x) - 1))
    down = all(x[j] >= x[j + 1] for j in range(len(x) - 1))
    return x, ok_strip, (up or down)


def full_check(f, a, delta, label, tag):
    x, ok, mono = hyp(f, a, delta)
    if not (ok and mono):
        VIOL.append(f'HYPOTHESIS NOT MET {label} {tag} strip={ok} mono={mono}')
        return D(0), D(1)
    n = len(f)
    z = [wave(t) for t in f]
    S = ZERO
    for v in z:
        S = add(S, v)
    absS = mod(S)
    K = q(delta / 2)
    marg = K - absS
    if marg < -TOL:
        VIOL.append(f"BOUND VIOLATED {label} {tag} margin {marg:.6E}")
    kw = {"min_margin": (marg, tag), "max_ratio": (absS / K, tag)}
    kw["fail_qdelta"] = int(absS > q(delta) + TOL)
    kw["fail_1_over_pidelta"] = int(absS > 1 / (PI * dec(delta)) + TOL)
    kw["eq_cases"] = int(abs(marg) <= TOL)
    if n >= 2:
        # w_j = (1 + i q(x_j - a))/2 ; check w_j z_{j+1} = (w_j - 1) z_j term by term
        w = [(D(1) / 2, q(t - a) / 2) for t in x]
        rel = max(mod(sub(mul(w[j], z[j + 1]), mul(sub(w[j], ONE), z[j]))) for j in range(n - 1))
        T = mul(w[0], z[0])
        for j in range(n - 2):
            T = add(T, mul(sub(w[j + 1], w[j]), z[j + 1]))
        last = mul(sub(w[n - 2], ONE), z[n - 1])
        Tfull = sub(T, last)
        idt = mod(sub(Tfull, S))
        mut = mod(sub(T, S))            # mutant: last term dropped from the identity
        var = sum((mod(sub(w[j + 1], w[j])) for j in range(n - 2)), D(0))
        B = 1 / (2 * cs(PI * dec(delta))[1])
        e0, e1 = mod(w[0]), mod(sub(w[n - 2], ONE))
        if not (idt < TOL and rel < TOL and var <= q(delta) + TOL and e0 <= B + TOL and e1 <= B + TOL
                and abs(2 * B + q(delta) - K) < TOL):
            VIOL.append(f"IDENTITY/PART FAILED {label} {tag} idt={idt:.3E} rel={rel:.3E} var={var} e0={e0} e1={e1}")
        kw.update(max_identity_err=(max(idt, rel), tag), min_mutant_lastterm=(mut, tag),
                  max_var_over_qdelta=(var / q(delta), tag))
    note(label, **kw)
    return absS, K


def run_discrete(rng):
    deltas = [Q(1, 2), Q(1, 3), Q(3, 10), Q(2, 7), Q(1, 4), Q(1, 5), Q(1, 7), Q(1, 10), Q(1, 50), Q(1, 101)]
    lengths = [0, 1, 2, 3, 4, 5, 7, 10, 20, 50, 100, 200]
    for d in deltas:
        for a in (-3, 0, 7):
            lo, hi, mid = a + d, a + 1 - d, a + Q(1, 2)
            for start in (Q(0), Q(-5, 7), Q(13, 4)):
                for n in lengths:
                    m = max(n - 1, 0)
                    fams = {"const_lo": [lo] * m, "const_hi": [hi] * m, "const_mid": [mid] * m,
                            "two_level_half": [lo] * (m // 2) + [hi] * (m - m // 2),
                            "two_level_third": [lo] * (m // 3) + [hi] * (m - m // 3)}
                    den = 1000
                    r = sorted(Q(rng.randint(0, den), den) * (hi - lo) + lo for _ in range(m))
                    if m >= 2:
                        r[0], r[-1] = lo, hi
                    fams["random_with_ends"] = r
                    fams["random_inner"] = sorted(Q(rng.randint(1, den - 1), den) * (hi - lo) + lo
                                                  for _ in range(m))
                    for name, inc in fams.items():
                        for direction, seq in (("up", inc), ("down", inc[::-1])):
                            f = [start]
                            for t in seq:
                                f.append(f[-1] + t)
                            f = f[:n]
                            tag = f"delta={d} a={a} start={start} n={n} {name} {direction}"
                            full_check(f, a, d, f"discrete n={'0' if n == 0 else '1' if n == 1 else '2' if n == 2 else '>=3'}", tag)


def run_near_extremal():
    # for each delta: max over two-level sequences (p increments lo, then hi), n <= 60
    out = []
    for d in [Q(1, 2), Q(2, 5), Q(1, 3), Q(3, 10), Q(2, 7), Q(1, 4), Q(1, 5), Q(1, 6), Q(1, 7), Q(1, 8), Q(1, 10), Q(1, 50)]:
        best = (D(-1), "")
        for n in range(0, 61):
            m = max(n - 1, 0)
            for p in range(0, m + 1):
                inc = [d] * p + [1 - d] * (m - p)
                f = [Q(0)]
                for t in inc:
                    f.append(f[-1] + t)
                f = f[:n]
                S = mod(direct(f))
                K = q(d / 2)
                if S > K + TOL: VIOL.append(f'NEAR-EXTREMAL VIOLATION delta={d} n={n} p={p}')
                if S / K > best[0]:
                    best = (S / K, f"n={n} p={p}")
        out.append(f"near-extremal two-level search delta={d}: max |S|/q(delta/2) = {best[0]:.15f} at {best[1]}")
    return out


def run_equality():
    out = []
    worst = D(0)
    for m in range(1, 51):
        d = Q(1, 2 * m + 1)
        f = [Q(0)]
        for t in [d] * m + [1 - d] * m:
            f.append(f[-1] + t)
        assert len(f) == 2 * m + 1
        absS, K = full_check(f, 0, d, "equality family", f"m={m}")
        diff = abs(absS - K)
        worst = max(worst, diff)
        if m in (1, 2, 3, 10, 50):
            out.append(f"equality m={m}: |S| = {absS:.40f}  q(delta/2) = {K:.40f}  |diff| = {diff:.3E}")
    out.append(f"equality m=1..50: max | |S| - q(delta/2) | = {worst:.3E}")
    return out


def run_failing():
    out = []
    d = Q(1, 4)
    K = q(d / 2)
    for m in list(range(1, 51)) + [128]:
        for kind in ("alternating 1/4,3/4 (one strip, not monotone)", "increasing (2j+1)/4 (monotone, no common strip)"):
            if kind.startswith("alt"):
                inc = [Q(1, 4) if j % 2 == 0 else Q(3, 4) for j in range(2 * m - 1)]
            else:
                inc = [Q(2 * j + 1, 4) for j in range(2 * m - 1)]
            f = [Q(0)]
            for t in inc:
                f.append(f[-1] + t)
            assert len(f) == 2 * m
            x, ok, mono = hyp(f, 0, d)
            ok_some_a = any(hyp(f, a, d)[1] for a in range(-2, 2 * m + 2))
            S = direct(f)
            s2 = S[0] * S[0] + S[1] * S[1]
            assert abs(s2 - 2 * m * m) < TOL
            viol = s2 > K * K + TOL
            if m in (1, 2, 8, 50, 128):
                out.append(f"failing family {kind}, m={m}: hypotheses strip(a=0)={ok} strip(some a)={ok_some_a} "
                           f"monotone={mono}; |S|^2 = {s2:.6f} (2m^2 = {2*m*m}); exceeds q(1/8)^2 = {K*K:.6f}: {viol}")
    return out


def grid_case(k, xi, N, R, u, v, n):
    ts = [(k + j + xi) / N for j in range(n)]
    return ts


def strip_of(ts, R, N, u, v, scale):
    """Exact: is the (index or t) speed on the open span in one closed unit strip, with the bend of one sign?"""
    if len(ts) < 2:
        return None
    t0, t1 = ts[0], ts[-1]
    l, r = 2 * u + 6 * v * t0, 2 * u + 6 * v * t1
    if l * r < 0:
        return None
    s0, s1 = [scale * (2 * u * t + 3 * v * t * t) for t in (t0, t1)]
    lo, hi = min(s0, s1), max(s0, s1)
    a = lo.numerator // lo.denominator
    d = min(lo - a, a + 1 - hi)
    if d <= 0:
        return None
    return a, d, ("bend>=0" if l + r > 0 or (l == 0 and r == 0) else "bend<=0")


def run_grid():
    out = []
    mut_viol = []
    for k in (-40, -7, 0, 5, 23):
        for xi in (Q(0), Q(1, 3), Q(-5, 7)):
            for N in (Q(7, 2), Q(19), Q(100, 3)):
                for R in (1, 7, 50, 1000):
                    for u in range(-3, 4):
                        for v in range(-3, 4):
                            for n in (0, 1, 2, 3, 5, 10, 30):
                                ts = grid_case(k, xi, N, R, u, v, n)
                                f = [R * (u * t * t + v * t ** 3) for t in ts]
                                tag = f"k={k} xi={xi} N={N} R={R} u={u} v={v} n={n}"
                                if n <= 1:
                                    S = mod(direct(f))
                                    note("grid n<=1 (no hypothesis)", max_abs=(S, tag))
                                    continue
                                st = strip_of(ts, R, N, u, v, Q(R) / N)
                                if st is not None:
                                    a, d, side = st
                                    absS, K = full_check(f, a, d, f"grid {side}", tag)
                                    if absS > 2 / (PI * dec(d)) + TOL: VIOL.append(f'GRID 2/(pi delta) VIOLATED {tag}')
                                # mutant: the strip on the derivative in t (no factor 1/N)
                                stt = strip_of(ts, R, N, u, v, Q(R))
                                if stt is not None:
                                    a2, d2, _ = stt
                                    absS = mod(direct(f))
                                    if absS > q(d2 / 2) + TOL:
                                        mut_viol.append((absS - q(d2 / 2), tag, d2))
                                    note("mutant strip in t-variable", viol=int(absS > q(d2 / 2) + TOL),
                                         viol_2_over_pidelta=int(absS > 2 / (PI * dec(d2)) + TOL))
    mut_viol.sort(reverse=True)
    for e, tag, d2 in mut_viol[:3]:
        out.append(f"mutant strip-in-t worst excess {e:.6f} at {tag} (delta_t={d2})")
    return out


def run_vertex():
    """Grids through the vertex t0 = -u/(3v): split into the two monotone runs as in TRANSFER.md 2.3."""
    out = []
    worst_side = (D(10), "")
    unsplit_viol = 0
    total = 0
    for v in (-3, -2, -1, 1, 2, 3):
        for u in range(-9, 10):
            t0 = Q(-u, 3 * v)
            for N in (Q(7, 2), Q(19), Q(100, 3), Q(301, 3)):
                for xi in (Q(0), Q(1, 3), Q(-5, 7)):
                    for R in (1, 3, 20, 400):
                        for n in (5, 12, 40):
                            # k so that the samples straddle t0
                            k = int((t0 * N - xi) // 1) - n // 2
                            ts = [(k + j + xi) / N for j in range(n)]
                            f = [R * (u * t * t + v * t ** 3) for t in ts]
                            left = [j for j in range(n) if ts[j] <= t0]
                            right = [j for j in range(n) if ts[j] > t0]
                            if not left or not right:
                                continue
                            stL = strip_of([ts[j] for j in left], R, N, u, v, Q(R) / N) if len(left) >= 2 else ("single",)
                            stR = strip_of([ts[j] for j in right], R, N, u, v, Q(R) / N) if len(right) >= 2 else ("single",)
                            if stL is None or stR is None:
                                continue
                            # common strip across the whole run (the record's situation: one strip, split at t0)
                            lo = min(Q(R) / N * (2 * u * t + 3 * v * t * t) for t in ts + [t0])
                            hi = max(Q(R) / N * (2 * u * t + 3 * v * t * t) for t in ts + [t0])
                            a = lo.numerator // lo.denominator
                            d = min(lo - a, a + 1 - hi)
                            if d <= 0:
                                continue
                            tag = f"u={u} v={v} N={N} xi={xi} R={R} n={n} k={k}"
                            total += 1
                            SL = full_check([f[j] for j in left], a, d, "vertex left run", tag)[0]
                            SR = full_check([f[j] for j in right], a, d, "vertex right run", tag)[0]
                            S = mod(direct(f))
                            K = q(d / 2)
                            if not (S <= SL + SR + TOL and S <= 2 * K + TOL and S <= 4 / (PI * dec(d)) + TOL): VIOL.append(f'VERTEX VIOLATED {tag}')
                            m = 2 * K - S
                            if m < worst_side[0]:
                                worst_side = (m, tag)
                            if S > K + TOL:
                                unsplit_viol += 1
    out.append(f"vertex runs with one common strip: {total}; min of 2q(delta/2) - |S_J| = {worst_side[0]:.6E} at {worst_side[1]}")
    out.append(f"vertex runs where the unsplit sum exceeds the single bound q(delta/2): {unsplit_viol}")
    return out


def main():
    rng = random.Random(274)
    lines = []
    lines.append(f"pi check: {PI:.60f}")
    c, s = cs(PI / 6)
    lines.append(f"q(1/6) - sqrt(3) = {c/s - D(3).sqrt():.3E};  q(1/4) - 1 = {q(Q(1,4)) - 1:.3E}")
    run_discrete(rng)
    lines += run_equality()
    lines += run_failing()
    lines += run_near_extremal()
    lines += run_grid()
    lines += run_vertex()
    for label in sorted(stats):
        st = stats[label]
        parts = [f"{label}: count={st['count']}"]
        for kk in sorted(st):
            if kk == "count":
                continue
            vv = st[kk]
            if isinstance(vv, tuple):
                parts.append(f"  {kk} = {vv[0]:.6E} at [{vv[1]}]")
            else:
                parts.append(f"  {kk} = {vv}")
        lines.append("\n".join(parts))
    lines.append(f'violations recorded: {len(VIOL)}'); lines += VIOL[:50]
    lines.append(f"fresh e(x) evaluations: {calls}; elapsed seconds: {time.time() - t_start:.0f}")
    print("\n".join(lines))
    print("DONE")


if __name__ == "__main__":
    main()
