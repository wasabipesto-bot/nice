#!/usr/bin/env python3
"""Referee B, pull request 312: own checks written from the definitions.

e(x) = exp(2 pi i x); t_j = (j + xi)/N; W = {j in Z : 1/2 <= t_j < 3/4};
P(t) = 2ut + 3vt^2; S = sum_{j in W} e(T P(t_j));
rho = (1/#W) sum_{j in W} |H^-1 sum_{h<H} e(h beta P(t_j))|^2.
Every phase is reduced modulo one EXACTLY (integers) before any evaluation.
Evaluation: 50-digit Decimal (own series, pi by Machin) or IEEE doubles on the
exactly reduced fraction (per-term error below 1e-15; sums with math.fsum).
Standard library only. Size limit: MAXPTS points per case, asserted.
Modes: grid | example | mutants
"""
import sys, math
from fractions import Fraction as Fr
from decimal import Decimal as Dc, getcontext

MAXPTS = 9_000_000
getcontext().prec = 64


def _atan_inv(n):
    x = Dc(1) / n
    x2 = x * x
    s, term, k = Dc(0), x, 1
    while True:
        t = term / k
        if t == 0 or abs(t) < Dc(10) ** -70:
            break
        s += t if (k // 2) % 2 == 0 else -t
        term *= x2
        k += 2
    return s


PI = 4 * (4 * _atan_inv(5) - _atan_inv(239))
TINY = Dc(10) ** -66


def ceil_fr(x):
    return -((-x.numerator) // x.denominator)


def window(N, xi):
    lo = ceil_fr(Fr(N) / 2 - xi)
    hi = ceil_fr(Fr(3) * N / 4 - xi)
    W = range(lo, hi)
    # check against the definition exactly
    for j in (lo - 1, lo, hi - 1, hi):
        t = (Fr(j) + xi) / N
        assert (Fr(1, 2) <= t < Fr(3, 4)) == (lo <= j < hi)
    assert len(W) <= MAXPTS
    return W


def numerators(N, xi, T, u, v, W, linear=False):
    """r_j, den with T*P(t_j) = r_j/den mod 1, 0 <= r_j < den (exact)."""
    N, xi, T = Fr(N), Fr(xi), Fr(T)
    A, B = N.numerator, N.denominator
    p, q = xi.numerator, xi.denominator
    C, E = T.numerator, T.denominator
    den = E * q * q * A * A
    out = []
    for j in W:
        y = j * q + p                       # (j + xi) = y/q ; t = yB/(qA)
        if linear:                          # mutant: P(t) = (2u + 3v) t
            n = C * (2 * u + 3 * v) * y * q * A * B
        else:
            n = C * (2 * u * y * q * A * B + 3 * v * y * y * B * B)
        out.append(n % den)
    return out, den


def check_phase(N, xi, T, u, v, W, rs, den, k=3):
    for j, r in list(zip(W, rs))[:k] + list(zip(W, rs))[-k:]:
        t = (Fr(j) + Fr(xi)) / Fr(N)
        ph = Fr(T) * (2 * u * t + 3 * v * t * t)
        assert (ph - Fr(r, den)).denominator == 1


_cache = {}


def e50(r, den):
    key = (r, den)
    if key in _cache:
        return _cache[key]
    # x = r/den in [0,1); k = nearest quarter, y = x - k/4 in [-1/8, 1/8]
    k = (8 * r + den) // (2 * den)
    y = Fr(r, den) - Fr(k, 4)
    th = 2 * PI * Dc(y.numerator) / Dc(y.denominator)
    th2 = th * th
    c, s, tc, ts, n = Dc(0), Dc(0), Dc(1), th, 1
    while abs(tc) > TINY or abs(ts) > TINY:
        c += tc
        s += ts
        tc = -tc * th2 / ((2 * n - 1) * (2 * n))
        ts = -ts * th2 / ((2 * n) * (2 * n + 1))
        n += 1
    k %= 4
    val = [(c, s), (-s, c), (-c, -s), (s, -c)][k]
    if len(_cache) < 200000:
        _cache[key] = val
    return val


def e64(r, den):
    if 2 * r > den:
        r -= den
    x = 2 * math.pi * (r / den)
    return math.cos(x), math.sin(x)


def esum(rs, den, mult, prec):
    if prec == 50:
        re, im = Dc(0), Dc(0)
        for r in rs:
            a, b = e50((mult * r) % den, den)
            re += a
            im += b
        return re, im
    cs, ss = [], []
    for r in rs:
        a, b = e64((mult * r) % den, den)
        cs.append(a)
        ss.append(b)
    return math.fsum(cs), math.fsum(ss)


def mod(z):
    a, b = z
    if isinstance(a, Dc):
        return float((a * a + b * b).sqrt())
    return math.hypot(a, b)


def single(N, xi, T, u, v, prec=64):
    W = window(N, xi)
    m = len(W)
    rs, den = numerators(N, xi, T, u, v, W)
    if m:
        check_phase(N, xi, T, u, v, W, rs, den)
    S = mod(esum(rs, den, 1, prec)) if m else 0.0
    K = max(abs(u), abs(v))
    TK = Fr(T) * K
    ratio = S * math.sqrt(TK) / m if m else 0.0
    return m, S, ratio


def response(N, xi, beta, u, v, H, prec=64):
    """direct rho (block per point) and rho via lags; also lag ratios."""
    W = window(N, xi)
    m = len(W)
    rs, den = numerators(N, xi, beta, u, v, W)
    check_phase(N, xi, beta, u, v, W, rs, den)
    K = max(abs(u), abs(v))
    # direct
    terms = []
    for r in rs:
        if prec == 50:
            re, im = Dc(0), Dc(0)
            for h in range(H):
                a, b = e50((h * r) % den, den)
                re += a
                im += b
            terms.append((re * re + im * im) / (H * H))
        else:
            cs = [e64((h * r) % den, den) for h in range(H)]
            re = math.fsum(c for c, _ in cs)
            im = math.fsum(s for _, s in cs)
            terms.append((re * re + im * im) / (H * H))
    direct = (sum(terms) / m) if prec == 50 else math.fsum(terms) / m
    # lags
    acc = Dc(0) if prec == 50 else []
    lagmax = 0.0
    for l in range(1, H):
        M = esum(rs, den, l, prec)
        lr = mod(M) * math.sqrt(l * abs(Fr(beta)) * K) / m
        lagmax = max(lagmax, lr)
        if prec == 50:
            acc += (H - l) * M[0]
        else:
            acc.append((H - l) * M[0])
    if prec == 50:
        vialag = (m * H + 2 * acc) / (m * H * H)
        diff = float(abs(direct - vialag))
        direct = float(direct)
    else:
        vialag = (m * H + 2 * math.fsum(acc)) / (m * H * H)
        diff = abs(direct - vialag)
    HbK = H * abs(Fr(beta)) * K
    ratio = (direct - 1 / H) * math.sqrt(HbK)
    bound = 1 / H + 832 / math.sqrt(HbK)
    return m, direct, diff, ratio, bound, lagmax


NS = [8, 9, 10, Fr(23, 2), 16, 33, 64, 100, Fr(257, 2), 1000, Fr(10007, 3), 4096, 2 ** 14, 2 ** 16]
XIS = [Fr(0), Fr(1, 3), Fr(-3, 2), Fr(7, 2), Fr(999, 1000), Fr(-1, 7)]
UVS = [(1, 0), (-1, 0), (0, 1), (0, -1), (10, 1), (-10, 1), (10, -1), (-10, -1), (11, 1),
       (-11, -1), (9, 1), (-9, -1), (-9, 5), (9, -5), (3, -2), (-3, 2), (5, -3), (15, -8),
       (40, -21), (7, 7), (1, 1), (2, -1)]


def grid(out):
    worst1 = (0, ())
    worst2 = (-1e9, ())
    worstlag = (0, ())
    maxdiff = (0, ())
    agree = 0.0
    n1 = n2 = n50 = 0
    viol = []
    for N in NS:
        xis = XIS if N <= 1000 else XIS[:2]
        Hs = [1, 2, 3, 4, 8, 16] if N <= 4096 else ([1, 2, 4, 8] if N <= 2 ** 14 else [2, 8])
        for xi in xis:
            for (u, v) in UVS:
                K = max(abs(u), abs(v))
                Ts = [Fr(N) / (16 * K) * s for s in (1, Fr(1, 2), Fr(1, 7), Fr(1, 1000))]
                if Fr(1, K) <= Fr(N) / (16 * K):
                    Ts.append(Fr(1, K))
                for T in Ts:
                    m, S, r = single(N, xi, T, u, v)
                    n1 += 1
                    if N <= 33 and xi in (0, Fr(-3, 2)):
                        _, S5, r5 = single(N, xi, T, u, v, prec=50)
                        agree = max(agree, abs(S5 - S))
                        n50 += 1
                    if r > 208:
                        viol.append(("single", N, xi, T, u, v, r))
                    if r > worst1[0]:
                        worst1 = (r, (N, xi, T, u, v, m))
                for H in Hs:
                    for s in (1, Fr(1, 2), Fr(1, 10)):
                        beta = Fr(N) / (16 * H * K) * s
                        res = response(N, xi, beta, u, v, H)
                        n2 += 1
                        m, rho, diff, ratio, bound, lagmax = res
                        if N <= 33 and xi in (0, Fr(-3, 2)) and H <= 8:
                            res5 = response(N, xi, beta, u, v, H, prec=50)
                            agree = max(agree, abs(res5[1] - rho))
                            maxdiff = max(maxdiff, (res5[2], (N, xi, beta, u, v, H, 50)), key=lambda z: z[0])
                            n50 += 1
                        maxdiff = max(maxdiff, (diff, (N, xi, beta, u, v, H, 64)), key=lambda z: z[0])
                        if rho > bound or lagmax > 208:
                            viol.append(("estimate", N, xi, beta, u, v, H, rho, bound))
                        if H > 1 and ratio > worst2[0]:
                            worst2 = (ratio, (N, xi, beta, u, v, H, m, rho))
                        if lagmax > worstlag[0]:
                            worstlag = (lagmax, (N, xi, beta, u, v, H))
                        if H == 1:
                            assert abs(rho - 1) < 1e-12
    print(f"single cases {n1}, estimate cases {n2}, of which cross-checked at 50 digits {n50}", file=out)
    print(f"max |double - 50-digit| over cross-checked cases (|S| and rho): {agree:.3g}", file=out)
    print(f"max |direct rho - lag-identity rho|: {maxdiff[0]:.3g} at {maxdiff[1]}", file=out)
    print(f"violations of single (ratio > 208) or estimate: {len(viol)}", file=out)
    for x in viol[:20]:
        print("  VIOL", x, file=out)
    print(f"largest |S| sqrt(TK)/#W = {worst1[0]:.6f} at (N, xi, T, u, v, m) = {worst1[1]}", file=out)
    print(f"largest per-lag |M_l| sqrt(l beta K)/#W = {worstlag[0]:.6f} at {worstlag[1]}", file=out)
    print(f"largest (rho - 1/H) sqrt(H beta K) (H>1) = {worst2[0]:.6f} at (N, xi, beta, u, v, H, m, rho) = {worst2[1]}", file=out)


def example(out):
    N, H, beta, u, v, xi = 2 ** 25, 4, Fr(2 ** 19, 9), -9, 5, Fr(0)
    K = 9
    assert 16 * H * beta * K == N
    W = window(N, xi)
    m = len(W)
    rs0, den = numerators(N, xi, beta, u, v, W[:3])
    check_phase(N, xi, beta, u, v, W[:3], rs0, den)
    rsl, _ = numerators(N, xi, beta, u, v, W[-3:])
    check_phase(N, xi, beta, u, v, W[-3:], rsl, den)
    # here xi = 0, N = 2^25: phase = 2^19 (2u j N + 3v j^2)/(9 N^2) -> r_j = 2^19 (2u j N + 3v j^2) mod 9 N^2 / ... use den from numerators
    Pt, Pl = [], {1: [[], []], 2: [[], []], 3: [[], []]}
    part_t, part_l = [], {1: [[], []], 2: [[], []], 3: [[], []]}
    C, E = beta.numerator, beta.denominator
    first = []
    for idx, j in enumerate(W):
        r = (C * (2 * u * j * N + 3 * v * j * j)) % den
        if idx < 2000 or idx >= m - 2000:
            first.append(r)
        z = [e64((h * r) % den, den) for h in range(H)]
        re = z[0][0] + z[1][0] + z[2][0] + z[3][0]
        im = z[0][1] + z[1][1] + z[2][1] + z[3][1]
        part_t.append((re * re + im * im) / (H * H))
        for l in (1, 2, 3):
            part_l[l][0].append(z[l][0])
            part_l[l][1].append(z[l][1])
        if len(part_t) == 65536:
            Pt.append(math.fsum(part_t)); part_t = []
            for l in (1, 2, 3):
                Pl[l][0].append(math.fsum(part_l[l][0])); Pl[l][1].append(math.fsum(part_l[l][1]))
                part_l[l] = [[], []]
    Pt.append(math.fsum(part_t))
    for l in (1, 2, 3):
        Pl[l][0].append(math.fsum(part_l[l][0])); Pl[l][1].append(math.fsum(part_l[l][1]))
    assert rs0 == first[:3] and rsl == first[-3:]
    rho = math.fsum(Pt) / m
    Ms = {l: (math.fsum(Pl[l][0]), math.fsum(Pl[l][1])) for l in Pl}
    vialag = (m * H + 2 * sum((H - l) * Ms[l][0] for l in Ms)) / (m * H * H)
    bound = 1 / H + 832 / math.sqrt(H * beta * K)
    print(f"example N=2^25 xi=0 H=4 beta=2^19/9 (u,v)=(-9,5): #W = {m}, den = {den}, 16HbK/N = {16 * H * beta * K / N}", file=out)
    print(f"rho direct = {rho:.12f}; via lags = {vialag:.12f}; diff = {abs(rho - vialag):.3g}", file=out)
    print(f"bound 1/H + 832/sqrt(HbK) = {bound:.12f}; (rho - 1/H) sqrt(HbK) = {(rho - 0.25) * math.sqrt(H * beta * K):.6f}", file=out)
    for l in Ms:
        a = math.hypot(*Ms[l])
        print(f"lag {l}: |M|/#W = {a / m:.3e}; 208/sqrt(l beta K) = {208 / math.sqrt(l * beta * K):.6f}; |M| sqrt(l beta K)/#W = {a * math.sqrt(l * beta * K) / m:.6f}", file=out)
    mx = 0.0
    for r in first:
        re, im = Dc(0), Dc(0)
        for h in range(H):
            a, b = e50((h * r) % den, den)
            re += a
            im += b
        t50 = (re * re + im * im) / (H * H)
        z = [e64((h * r) % den, den) for h in range(H)]
        t64 = (math.fsum(c for c, _ in z) ** 2 + math.fsum(s for _, s in z) ** 2) / (H * H)
        mx = max(mx, abs(float(t50) - t64))
    print(f"per-point |double - 50 digit| on the first and last 2000 points: {mx:.3g}", file=out)


def mutants(out):
    P = lambda *a: print(*a, file=out)
    # 1. alias control
    N, H, xi = 2 ** 20, 8, Fr(0)
    beta = Fr(N, 2)
    W = window(N, xi)
    rs, den = numerators(N, xi, beta, 1, 0, W)
    allint = all(r == 0 for r in rs)
    P(f"[alias] N=2^20 xi=0 (u,v)=(1,0) beta=N/2 H=8: #W={len(W)}; phase integral at every point: {allint}; "
      f"rho = 1 exactly; 16HbK/N = {16 * H * beta / N}; bound w/o step = {1 / 8 + 832 / math.sqrt(8 * beta):.8f}")
    # 2. step factor replaced by f: single at T = N/(fK), estimate at beta = N/(fHK)
    for f in (8, 4, 2, 1):
        w1, w2, fails = 0.0, -1e9, []
        for N in (64, 1000, 4096, 2 ** 14, 2 ** 17):
            for xi in (Fr(0), Fr(1, 3)):
                for (u, v) in UVS:
                    K = max(abs(u), abs(v))
                    if N >= 2 ** 14 and (u, v) not in [(1, 0), (-1, 0), (0, 1), (10, 1), (-9, 5), (3, -2), (2, -1), (7, 7)]:
                        continue
                    T = Fr(N, f * K)
                    m, S, r = single(N, xi, T, u, v)
                    w1 = max(w1, r)
                    if r > 208:
                        fails.append(("single", N, xi, u, v, round(r, 3)))
                    if N <= 4096:
                        for H in (2, 3, 4, 8):
                            beta = Fr(N, f * H * K)
                            res = response(N, xi, beta, u, v, H)
                            w2 = max(w2, res[3])
                            if res[1] > res[4]:
                                fails.append(("estimate", N, xi, u, v, H, res[1], res[4]))
        P(f"[factor {f}] largest single ratio {w1:.4f} (vs 208); largest (rho-1/H)sqrt(HbK) {w2:.4f} (vs 832); failures {len(fails)}: {fails[:6]}")
    # factor 1, estimate: H = 2, beta = N/(2K), v = 0, xi = 0: lag-1 phase exactly integral
    N = 2 ** 22
    W = window(N, Fr(0))
    rs, den = numerators(N, Fr(0), Fr(N, 2), 1, 0, W)
    P(f"[factor 1, estimate] N=2^22 H=2 beta=N/2 (u,v)=(1,0): phase integral everywhere {all(r == 0 for r in rs)}; "
      f"rho = 1 > bound {1 / 2 + 832 / math.sqrt(2 * N / 2):.6f}; 1*HbK = N")
    # factor 2, single: T = N/2, u=1, v=0, xi=0: phase j exactly
    N = 2 ** 17
    W = window(N, Fr(0))
    rs, den = numerators(N, Fr(0), Fr(N, 2), 1, 0, W)
    P(f"[factor 2, single] N=2^17 T=N/2 (u,v)=(1,0): phase integral everywhere {all(r == 0 for r in rs)}; "
      f"|S|/#W = 1; bound/#W = 208/sqrt(N/2) = {208 / math.sqrt(N / 2):.6f}")
    # 3. K -> min(|u|,|v|): u=1, v=12N, T=N/16 (16 T min = N), xi = -1/36: e(phase) = const * e(j^2/4)
    N = 2 ** 21
    u, v, T, xi = 1, 12 * N, Fr(N, 16), Fr(-1, 36)
    W = window(N, xi)
    rs, den = numerators(N, xi, T, u, v, W)
    r0, j0 = rs[0], W[0]
    ok = all((Fr(r - r0, den) - Fr(j * j - j0 * j0, 4)).denominator == 1 for j, r in zip(W, rs))
    ev = sum(1 for j in W if j % 2 == 0)
    od = len(W) - ev
    S = math.hypot(ev, od)
    P(f"[K=min] N=2^21 (u,v)=(1,{v}) T=N/16 xi=-1/36: phase = const + j^2/4 mod 1 at every point: {ok}; "
      f"|S|/#W = {S / len(W):.6f} > 208/sqrt(T*1) = {208 / math.sqrt(T):.6f}; true 16TK/N = {16 * T * v / N}")
    # 4. linear phase P(t) = (2u+3v)t with (u,v)=(3,-2): identically zero
    N = 2 ** 20
    T = Fr(N, 48)
    W = window(N, Fr(0))
    rs, den = numerators(N, Fr(0), T, 3, -2, W, linear=True)
    P(f"[linear] N=2^20 (u,v)=(3,-2) T=N/48 (16TK=N), P=(2u+3v)t: phase zero everywhere {all(r == 0 for r in rs)}; "
      f"|S|/#W = 1 > 208/sqrt(TK) = {208 / math.sqrt(T * 3):.6f}")
    # 5. transition 10|v| = K on both sides at equality of the step
    w = 0.0
    for (u, v) in [(10, 1), (-10, 1), (10, -1), (-10, -1), (11, 1), (-11, -1), (9, 1), (-9, -1), (20, 2), (21, 2), (19, 2)]:
        for N in (64, Fr(257, 2), 4096):
            for xi in (Fr(0), Fr(-1, 7)):
                K = max(abs(u), abs(v))
                w = max(w, single(N, xi, Fr(N, 16 * K), u, v)[2])
    P(f"[transition 10|v|=K] largest single ratio {w:.4f} (both sides, step equality)")
    # 6. N just below 8 (and smaller), step equality
    w, mm = 0.0, []
    for N in (Fr(799, 100), 7, Fr(11, 2), 5, 4, Fr(7, 2), 2):
        for xi in (Fr(0), Fr(1, 3), Fr(-1, 2), Fr(9, 10)):
            for (u, v) in UVS:
                K = max(abs(u), abs(v))
                m, S, r = single(N, xi, Fr(N, 16 * K), u, v)
                mm.append(m)
                w = max(w, r)
                if m:
                    res = response(N, xi, Fr(N, 16 * 2 * K), u, v, 2)
                    w = max(w, res[1] / res[4])
    P(f"[N<8] window sizes {min(mm)}..{max(mm)}; largest single ratio / estimate rho/bound {w:.4f} (claims hold: TK <= N/16 < 1/2)")
    # 7. saving with a^2 HbK >= 1 replaced by a HbK >= 1: a = 1/H, beta = 5/27, (u,v)=(-9,5), H=2^17, N=2^22
    N, H, u, v, beta, xi = 2 ** 22, 2 ** 17, -9, 5, Fr(5, 27), Fr(0)
    K = 9
    a = Fr(1, H)
    assert a * H >= 1 and a * H * beta * K >= 1 and 16 * H * beta * K <= N and a * a * H * beta * K < 1
    W = window(N, xi)
    rs, den = numerators(N, xi, beta, u, v, W)
    check_phase(N, xi, beta, u, v, W, rs, den)
    tot = []
    for r in rs:
        if r == 0:
            tot.append(1.0)
            continue
        x = r / den if 2 * r <= den else (den - r) / den
        hr = (H * r) % den
        y = hr / den if 2 * hr <= den else (den - hr) / den
        tot.append((math.sin(math.pi * y) / (H * math.sin(math.pi * x))) ** 2)
    rho = math.fsum(tot) / len(W)
    P(f"[saving, aHbK>=1] N=2^22 H=2^17 a=1/H beta=5/27 (u,v)=(-9,5): rho = {rho:.6f} vs 833a = {833 * a:.6f} "
      f"(a HbK = {float(a * H * beta * K):.4f}, a^2 HbK = {float(a * a * H * beta * K):.3g}); closed form sin^2(pi H x)/(H sin pi x)^2")
    # closed form vs direct on a small case
    rr, dd = numerators(64, Fr(1, 3), Fr(64, 16 * 4 * 9), -9, 5, window(64, Fr(1, 3)))
    cf = 0.0
    for r in rr:
        x = r / dd
        z = [e64((h * r) % dd, dd) for h in range(4)]
        d = (math.fsum(c for c, _ in z) ** 2 + math.fsum(s for _, s in z) ** 2) / 16
        c = 1.0 if r == 0 else (math.sin(math.pi * ((4 * r) % dd) / dd) / (4 * math.sin(math.pi * x))) ** 2
        cf = max(cf, abs(c - d))
    P(f"  closed form vs direct block sum on a small case: max diff {cf:.3g}")
    # 8. term 1/H dropped: H = 1, rho = 1 identically
    N, beta = 2 ** 24, Fr(2 ** 20)
    P(f"[1/H dropped] H=1, (u,v)=(1,0), beta=2^20, N=2^24 (16HbK=N): rho = 1 identically > 832/sqrt(HbK) = {832 / math.sqrt(beta):.6f}")
    # 9. negative beta: rho(-beta) = rho(beta); Lean's sqrt of a negative is 0, 832/0 = 0
    worst = 0.0
    fails = 0
    for (u, v) in UVS:
        K = max(abs(u), abs(v))
        for H in (2, 4):
            b = Fr(64, 16 * H * K) / 3
            p = response(64, Fr(1, 3), b, u, v, H)
            q = response(64, Fr(1, 3), -b, u, v, H)
            worst = max(worst, abs(p[1] - q[1]))
            if q[1] > 1 / H:
                fails += 1
    P(f"[negative beta] |rho(beta) - rho(-beta)| max {worst:.3g} over {len(UVS) * 2} cases; "
      f"literal bound with sqrt(neg)=0 (rho <= 1/H) fails in {fails} of them; with |beta| the bound holds")


if __name__ == "__main__":
    mode = sys.argv[1]
    with open(f"out_{mode}.txt", "w") as out:
        {"grid": grid, "example": example, "mutants": mutants}[mode](out)
    with open(f"done_{mode}", "w") as fh:
        fh.write("done\n")
