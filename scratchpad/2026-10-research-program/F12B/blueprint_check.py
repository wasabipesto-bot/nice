#!/usr/bin/env python3
"""blueprint_check.py: tests of every identity and structural statement of BLUEPRINT-F12B.

Standard library only.  Run on eventeo:  nice -n 10 python3 -I blueprint_check.py > blueprint_check.out
Each group prints  [c <letter> <name>] <count> instances, <failures> failures.
Exact parts use integers and fractions; analytic parts use floating point with a tolerance and
are inequalities with room, or identities checked to 1e-9.
The definitions below mirror F12B/Defs.lean line by line.
"""
import cmath, math, random, sys
from fractions import Fraction as Fr
from itertools import product

random.seed(20261214)
TOL = 1e-9
FAILS = []

def report(tag, n, bad, extra=""):
    print(f"[c {tag}] {n} instances, {bad} failures {extra}".rstrip())
    sys.stdout.flush()
    if bad:
        FAILS.append(tag)

# ---------------------------------------------------------------- definitions (Defs.lean)
def natlog2(m):            # Nat.log 2 m  (0 for m = 0)
    return m.bit_length() - 1 if m > 0 else 0
def LL(m): return natlog2(m) + 1
def Tsc_exp(): return 4    # Tsc m = LL m ^ 4
def sres(M): return range(-(M // 2), M - M // 2)
def ee(x): return cmath.exp(2j * math.pi * x)
def esum(b, N, lab, h): return sum(ee(h * lab(i) / b) for i in range(N))
def fsum(b, S, h): return sum(ee(h * d / b) for d in S)
def binc(M, y0, th): return sum(ee(-(th * y / M)) for y in range(y0, M)) / M
def linLab(m, B, s, y0, i):
    N = (B + s * i) % m
    return N + (1 if y0 <= N else 0)
def bdig(b, p, Y):
    m = b - 1
    return b * (Y % m ** p) // m ** p
def choose2(k): return k * (k - 1) // 2
def sY(m, X, U, k): return X + m * (U - (k + 1) * X)
def qY(m, X, U, al, be, k): return X + m * (U - (k + 1) * X) + m * m * (al + be * k + X * choose2(k))
def sLab(b, X, U, k): return bdig(b, 2, sY(b - 1, X, U, k))
def qLab(b, X, U, al, be, k): return bdig(b, 3, qY(b - 1, X, U, al, be, k))
def distInt(x): return abs(x - round(x))
def je2(u, v): return [2 * (u + v), (u + v) + v, 2 * v, u + v, v, 0]
def jz2(a, c): return [a ** 2, 2 * a * (c - a), (c - a) ** 2, -(2 * a * c), -(2 * (c - a) * c), c ** 2]
def je3(u, v): return [3 * (u + v), 2 * (u + v) + v, (u + v) + 2 * v, 3 * v, 2 * (u + v), (u + v) + v, 2 * v, u + v, v, 0]
def jz3(a, c): return [a ** 3, 3 * a ** 2 * (c - a), 3 * a * (c - a) ** 2, (c - a) ** 3, -(3 * a ** 2 * c),
                       -(6 * a * (c - a) * c), -(3 * (c - a) ** 2 * c), 3 * a * c ** 2, 3 * (c - a) * c ** 2, -c ** 3]
def JX(e, z, k): return sum(zt for et, zt in zip(e, z) if k < et)
def JU(e, z, k): return sum(et * zt for et, zt in zip(e, z) if k < et)
def JA(e, z, k): return sum(zt * choose2(max(et - 1, 0)) for et, zt in zip(e, z) if k < et)
def Zhi(b, e, z, k): return sum(zt * b ** (et - k - 1) for et, zt in zip(e, z) if k < et)
def Zlo(b, e, z, k): return sum(zt * b ** et for et, zt in zip(e, z) if et <= k)
def blk(e, q, ln, eps): return [k for k in range(ln) if eps + q <= k and all(et <= eps for et in e if et <= k)]
def dig(b, N, i): return N // b ** i % b
def digits(b, N):
    out = []
    while N:
        N, r = divmod(N, b)
        out.append(r)
    return out
def tworun(b, u, v, a, c):
    return sum(c * b ** i for i in range(v)) + sum(a * b ** i for i in range(v, u + v))
def igcd(x, m): return math.gcd(abs(x), m)

def words(bases, per, maxL=None):
    """real two-run words: generic digits and every edge case of the bridge"""
    for b in bases:
        m = b - 1
        Lfull = -(-b // 5)
        for t in range(per):
            L = Lfull if maxL is None else min(Lfull, maxL)
            L = max(L, 2)
            kind = t % 12
            u = random.randint(1, L - 1)
            if kind == 1: u = 1
            if kind == 2: u = L - 1
            if kind == 3: u = L // 2
            if kind == 4: u = max(1, L // 3)
            if kind == 5: u = min(L - 1, 2)
            v = L - u
            a = random.randint(1, m); c = random.randint(0, m)
            if kind == 6: c = 0
            if kind == 7: c = a
            if kind == 8: a = m
            if kind == 9: c = m
            if kind == 10:
                g = next((d for d in range(2, 50) if m % d == 0), 1)
                a = g * random.randint(1, m // g); c = g * random.randint(0, m // g)
            if kind == 11: a = 1; c = m - 1 if m > 1 else 0
            yield b, u, v, a, c

# ---------------------------------------------------------------- A. Scale
def group_A():
    bad = n = 0
    for m in list(range(1, 3000)) + [2 ** k + d for k in range(2, 70) for d in (-1, 0, 1)]:
        n += 1
        if not (2 ** (LL(m) - 1) <= m < 2 ** LL(m)): bad += 1
        if not LL(m ** 3) <= 3 * LL(m): bad += 1
    if not LL(0) == 1: bad += 1
    report("A LL_spec, LL_cube", n, bad)
    bad = n = 0; H = Fr(0)
    for j in range(1, 6001):
        H += Fr(1, j); n += 1
        if not H <= LL(j): bad += 1
    report("A harm_le", n + 1, bad + (0 if 0 <= LL(0) else 1))
    # LL_large: 10^(10^9) >= 8^(10^9) = 2^(3*10^9), so Nat.log 2 m >= 3*10^9 and LL m >= 3*10^9 + 1
    bad = 0
    if not 8 <= 10: bad += 1
    # dyadic_pow: x >= 3*10^9, K = 8*10^6.  j = Nat.log 2 x >= 31, x < 2^(j+1), x^K < 2^((j+1)K);
    # (j+1) K <= x - 1:  j = 31 from x >= 3*10^9;  j >= 32 from x >= 2^j and (j+1) K <= 2^j - 1
    K = 8 * 10 ** 6
    if not natlog2(3 * 10 ** 9) == 31: bad += 1
    if not 32 * K <= 3 * 10 ** 9 - 1: bad += 1
    if not 33 * K <= 2 ** 32 - 1: bad += 1
    for j in range(32, 400):       # induction step (j+2) K <= 2 (j+1) K <= 2^(j+1) - 2
        if not (j + 2) * K <= 2 * (j + 1) * K: bad += 1
    # exact small-scale twin of the same argument: x^K' <= 2^(x-1) for x >= x0 with (j+1) K' <= x - 1
    for (x0, Kp) in ((64, 9), (1000, 99), (5000, 380)):
        for x in range(x0, x0 + 400):
            if not x ** Kp <= 2 ** (x - 1): bad += 1
    # scale_pow: Tsc^2000000 = LL^8000000 <= 2^(LL-1) <= m ; Tsc_large
    if not 4 * 2000000 == K: bad += 1
    if not (3 * 10 ** 9) ** 4 >= 10 ** 36: bad += 1
    if not 400000 <= 3 * 10 ** 9: bad += 1
    report("A LL_large, dyadic_pow, scale_pow, Tsc_large (logic)", 1200 + 368 + 8, bad)

# ---------------------------------------------------------------- B. Fourier
def group_B():
    bad = n = 0
    for M in range(1, 60):
        S = list(sres(M)); n += 1
        if len(S) != M or any(2 * abs(j) > M for j in S) or 0 not in S: bad += 1
        if len({j % M for j in S}) != M: bad += 1
        for nn in (0, 1, -1, M, 2 * M, 3, -M, 7):
            s = sum(ee(nn * j / M) for j in S)
            want = M if nn % M == 0 else 0
            if abs(s - want) > TOL: bad += 1
        F = [random.random() + 1j * random.random() for _ in range(M)]
        if abs(sum(F[j % M] for j in S) - sum(F)) > TOL: bad += 1
    report("B sres_card, sres_abs, zero_mem_sres, sres_inj, sum_sres_eq_range, orth_sres", n, bad)
    bad = n = 0
    for _ in range(300):
        b = random.randint(2, 40)
        N1, N2 = random.randint(0, 30), random.randint(0, 30)
        l1 = [random.randrange(b) for _ in range(N1)]; l2 = [random.randrange(b) for _ in range(N2)]
        E1 = {h: esum(b, N1, lambda i: l1[i], h) for h in sres(b)}
        E2 = {h: esum(b, N2, lambda i: l2[i], h) for h in sres(b)}
        cnt = sum(1 for x in l1 for y in l2 if x == y)
        n += 1
        if abs(sum(E1[h] * E2[h].conjugate() for h in sres(b)) - b * cnt) > 1e-7: bad += 1
        if any(abs(E1[h]) > N1 + TOL for h in sres(b)): bad += 1
        h = random.randint(-50, 50)
        if abs(esum(b, N1, lambda i: l1[i], h + b) - esum(b, N1, lambda i: l1[i], h)) > TOL: bad += 1
        if cnt == 0:
            if N1 * N2 > sum(abs(E1[h]) * abs(E2[h]) for h in sres(b) if h != 0) + 1e-7: bad += 1
        S = set(random.sample(range(b), random.randint(0, b)))
        Fs = {h: fsum(b, S, h) for h in sres(b)}
        if abs(sum(abs(Fs[h]) ** 2 for h in sres(b)) - b * len(S)) > 1e-7: bad += 1
        for d in range(b):
            val = sum((Fs[h].conjugate() / b) * ee(h * d / b) for h in sres(b))
            if abs(val - (1 if d in S else 0)) > 1e-7: bad += 1
        h1, h2 = random.randint(-9, 9), random.randint(-9, 9)
        cf = sum(ee(h2 * d / b) * ee(h1 * d / b).conjugate() for d in range(b)) / b
        if abs(cf - (1 if (h2 - h1) % b == 0 else 0)) > 1e-7: bad += 1
        g = [random.random() - .5 + 1j * (random.random() - .5) for _ in range(b)]
        g2 = [random.random() - .5 + 1j * (random.random() - .5) for _ in range(b)]
        cg = sum(g[d] * ee(h1 * d / b).conjugate() for d in range(b)) / b
        if abs(cg) ** 2 > sum(abs(x) ** 2 for x in g) / b + TOL: bad += 1
        cgg = sum(g[d] * g2[d] * ee(h1 * d / b).conjugate() for d in range(b)) / b
        if abs(cgg) ** 2 > (sum(abs(x) ** 2 for x in g) / b) * (sum(abs(x) ** 2 for x in g2) / b) + TOL: bad += 1
        Sh = random.sample(list(sres(b)), random.randint(0, b))
        a = {h: random.random() - .5 + 1j * (random.random() - .5) for h in Sh}
        l2n = sum(abs(sum(a[h] * ee(h * d / b) for h in Sh)) ** 2 for d in range(b)) / b
        if abs(l2n - sum(abs(a[h]) ** 2 for h in Sh)) > 1e-7: bad += 1
    report("B esum_add_period, norm_esum_le, cross_count, forcing, parseval_fsum, inversion_fsum, "
           "coef_chi, coef_norm_sq_le, coef_mul_norm_sq_le, l2_of_coeffs", n, bad)

# ---------------------------------------------------------------- C. Bins
def group_C():
    bad = n = 0; worst = 0.0
    for _ in range(400):
        M = random.randint(1, 60); y0 = random.randint(0, M + 2)
        th = random.uniform(-2 * M, 2 * M)
        c = binc(M, y0, th); n += 1
        if abs(c) > 1 + TOL: bad += 1
        if abs(c) * (2 * M * distInt(th / M)) > 1 + 1e-7: bad += 1
        th2 = random.uniform(-M / 2, M / 2)
        if abs(distInt(th2 / M) - abs(th2) / M) > TOL: bad += 1
    report("C binc_norm_le_one, binc_norm_le, distInt_small", n, bad)
    bad = n = 0
    for M in list(range(2, 70)) + [128, 255, 256, 500]:
        for kap in (-0.5, 0.5, 0.0, 0.25, -0.31, 0.4999):
            for y0 in (0, M // 3, M - 1):
                tot = 0.0; n += 1
                for j in sres(M):
                    c = abs(binc(M, y0, j + kap)); tot += c
                    if j != 0:
                        if (abs(j) - 0.5) / M > distInt((j + kap) / M) + TOL: bad += 1
                        if c * (2 * abs(j) - 1) > 1 + 1e-7: bad += 1
                worst = max(worst, tot / (2 * LL(M)))
                if tot > 2 * LL(M) + 1e-7: bad += 1
    report("C distInt_bin, binc_env, sum_binc_le", n, bad, f"(max sum/(2 LL M) = {worst:.4f})")
    bad = n = 0
    for _ in range(150):
        M = random.randint(1, 40); y0 = random.randint(0, M); th = random.uniform(-3, 3)
        for y in range(M):
            s = sum(binc(M, y0, j + th) * ee(j * y / M) for j in sres(M)); n += 1
            want = ee(-(th * y / M)) if y0 <= y else 0
            if abs(s - want) > 1e-7: bad += 1
    report("C bin_expand", n, bad)
    bad = n = 0
    for m in range(2, 8):
        for p in (1, 2, 3):
            M = m ** p
            for _ in range(12):
                h = random.randint(-3 * m, 3 * m); Y = random.randint(-10 ** 6, 10 ** 6)
                lhs = ee(h * bdig(m + 1, p, Y) / (m + 1))
                rhs = sum(binc(M, 0, j + h / (m + 1)) * ee((h + j * (m + 1)) * Y / M) for j in sres(M))
                n += 1
                if abs(lhs - rhs) > 1e-6: bad += 1
    report("C bdig_expand (every bin, m = 2..7, p = 1, 2, 3)", n, bad)
    bad = n = 0
    for _ in range(300):
        m = random.randint(2, 40); B = random.randint(0, 200); s = random.randint(0, 200)
        y0 = random.randint(0, m + 1); h = random.randint(-2 * m, 2 * m); i = random.randint(0, 100)
        lhs = ee(h * linLab(m, B, s, y0, i) / (m + 1))
        k = h / (m + 1)
        rhs = sum((binc(m, 0, j + k) + (ee(k) - 1) * binc(m, y0, j + k)) * ee((h + j) * (B + s * i) / m)
                  for j in sres(m))
        n += 1
        if abs(lhs - rhs) > 1e-6: bad += 1
    report("C linLab_expand", n, bad)

# ---------------------------------------------------------------- D. Linear
def group_D():
    bad = n = 0
    for _ in range(3000):
        m = random.randint(1, 60); B = random.randint(0, 300); s = random.randint(0, 300)
        y0 = random.randint(0, m + 2); i = random.randint(0, 300); n += 1
        if not linLab(m, B, s, y0, i) < m + 1: bad += 1
        P = m // math.gcd(s, m)
        if linLab(m, B, s, y0, i + P) != linLab(m, B, s, y0, i): bad += 1
        # linLab_card: N > P + 2 forces a repeated label outside any two exceptional indices
        N = P + 3
        Z = set(random.sample(range(N), 2))
        ok = any(linLab(m, B, s, y0, i1) == linLab(m, B, s, y0, i2)
                 for i1 in range(N) for i2 in range(i1 + 1, N) if i1 not in Z and i2 not in Z)
        if not ok: bad += 1
        # and labels within one period are distinct
        labs = [linLab(m, B, s, y0, j) for j in range(P)]
        if len(set(labs)) != P: bad += 1
    report("D linLab_lt, linLab_period, linLab_card (+ distinct within a period)", n, bad)
    bad = n = 0; worst = 0
    for M in range(1, 400):
        s_ = sum(1 / (2 * distInt(l / M)) for l in range(1, M)); n += 1
        worst = max(worst, s_ / (M * LL(M)))
        if s_ > M * LL(M) + 1e-7: bad += 1
    report("D sum_inv_distInt", n, bad, f"(max ratio {worst:.4f})")
    bad = n = 0; worst = 0
    for _ in range(500):
        m = random.randint(1, 90); s = random.randint(0, 3 * m); N = random.randint(0, 3 * m)
        gam = [random.uniform(-5, 5) for _ in range(m)]
        tot = sum(abs(sum(ee(gam[l] + l * s * i / m) for i in range(N))) for l in range(m)); n += 1
        bound = N * math.gcd(s, m) + m * LL(m)
        worst = max(worst, tot / bound if bound else 0)
        if tot > bound + 1e-6: bad += 1
    report("D sum_geom_full", n, bad, f"(max ratio {worst:.4f})")
    bad = n = 0; worst = 0
    cases = []
    for m in list(range(2, 40)) + [64, 97, 120, 127, 128, 210, 256, 331, 360]:
        for _ in range(4 if m < 100 else 2):
            s = random.choice([0, 1, m - 1, random.randint(0, m), random.randint(0, m), 2, 3, m // 2, m])
            g = math.gcd(s, m)
            Nmax = 3 * m // g
            N = random.choice([Nmax, max(0, Nmax - 1), m // g, random.randint(0, Nmax), (m // g) + 2 if (m // g) + 2 <= Nmax else Nmax])
            cases.append((m, random.randint(0, m), s, random.randint(0, m), N))
    for (m, B, s, y0, N) in cases:
        b = m + 1
        labs = [linLab(m, B, s, y0, i) for i in range(N)]
        tot = 0.0
        for h in sres(b):
            tot += abs(sum(ee(h * d / b) for d in labs))
        n += 1
        bound = 64 * LL(m) ** 2 * (m + 1)
        worst = max(worst, tot / bound)
        if tot > bound + 1e-6: bad += 1
    report("D linear_estimate (N gcd(s,m) <= 3m, including N = 3 periods and s = 0)", n, bad,
           f"(max ratio {worst:.4f})")

# ---------------------------------------------------------------- E. Shift
def group_E():
    bad = n = 0; worst = 0
    for _ in range(1500):
        m = random.randint(1, 70); t = random.randint(-3 * m, 3 * m)
        be, ga = random.uniform(-3, 3), random.uniform(-3, 3); k1 = random.randint(0, 50)
        ph = lambda k: t * choose2(k) / m + be * k + ga
        i, i2 = random.randint(0, 20), random.randint(0, 20)
        if (t * (i - i2)) % m != 0:
            s = sum(ee(ph(k1 + k + i)) * ee(ph(k1 + k + i2)).conjugate() for k in range(m)); n += 1
            if abs(s) > 1e-6: bad += 1
        # order of e(t/m)
        order = m // math.gcd(t, m)
        H = random.randint(1, order); N = random.randint(0, m)
        S = sum(ee(ph(k1 + j)) for j in range(N)); n += 1
        rhs = math.sqrt(N * m * H) + H * H
        worst = max(worst, H * abs(S) / rhs)
        if H * abs(S) > rhs + 1e-6: bad += 1
    report("E shift_orth, shift_bound", n, bad, f"(max lhs/rhs {worst:.4f})")
    # control: the hypothesis on the order is needed
    viol = 0
    for m in (12, 30, 64):
        t = m // 2 * 2 if m % 4 == 0 else 2          # small order
        order = m // math.gcd(t, m)
        H = 4 * order; N = m
        S = sum(ee(t * choose2(k) / m) for k in range(N))
        if H * abs(S) > math.sqrt(N * m * H) + H * H: viol += 1
    print(f"[c E control] without the order hypothesis the bound fails in {viol} of 3 samples")

# ---------------------------------------------------------------- F. Tail
def group_F():
    bad = n = 0; worst = 0
    for _ in range(4000):
        D = random.randint(1, 30); J = random.randint(1, 40); M = random.randint(J + 1, 3000)
        S = []; x = J + random.randint(1, D + 3)
        while x <= M and len(S) < 60:
            S.append(x); x += D + random.choice([0, 0, 0, 1, 2, random.randint(0, 40)])
        tot = sum(Fr(1, j) for j in S); n += 1
        bound = Fr(1, J) + Fr(LL(M), D)
        worst = max(worst, float(tot / bound))
        if tot > bound: bad += 1
    report("F spaced_sum", n, bad, f"(max ratio {worst:.4f})")
    bad = n = 0
    for _ in range(30000):
        m = random.randint(2, 400); X = random.randint(-10 ** 4, 10 ** 4)
        g = igcd(X, m)
        d, d2 = random.randint(0, 12), random.randint(0, 12); h = random.randint(-m, m)
        js = [j for j in range(-40, 40) if (d * (h + j * (m + 1)) * X) % m == 0]
        js2 = [j for j in range(-40, 40) if (d2 * (h + j * (m + 1)) * X) % m == 0]
        for j in js[:6]:
            for j2 in js[:6]:
                n += 1
                if (g * (d * (j - j2))) % m != 0: bad += 1
            for j2 in js2[:6]:
                n += 1
                if (g * (d * d2 * (j - j2))) % m != 0: bad += 1
        nu = random.randint(-10 ** 5, 10 ** 5)
        if (d * nu * X) % m == 0:
            n += 1
            if (g * d * nu) % m != 0: bad += 1
        q = random.randint(-500, 500)
        if (q * X) % m == 0:
            n += 1
            if (g * q) % m != 0: bad += 1
    report("F bad_spacing_same, bad_spacing, bad_den, dvd_mul_gcd", n, bad)

# ---------------------------------------------------------------- G. Drift
def group_G():
    bad = n = 0
    for _ in range(400):
        q = random.randint(1, 12); N = random.randint(0, 80)
        F = [random.random() for _ in range(N + 200)]
        lhs = sum(F[:N])
        rhs = sum(F[rho + q * i] for rho in range(q) for i in range((N + q - 1 - rho) // q)); n += 1
        if abs(lhs - rhs) > TOL: bad += 1
        # every index is < N
        if any(rho + q * i >= N for rho in range(q) for i in range((N + q - 1 - rho) // q)): bad += 1
    report("G sum_range_classes", n, bad)
    bad = n = 0
    for _ in range(20000):
        m = random.randint(0, 300); X, U, al, be = (random.randint(-10 ** 5, 10 ** 5) for _ in range(4))
        r = random.randint(0, 30); k0 = random.randint(0, 200); i = random.randint(0, 50)
        diff = qY(m, X, U, al, be, k0 + 2 * r * i) - qY(m, X, U, al, be, k0) + m * (2 * r * i * X)
        n += 1
        if m == 0 or r == 0:
            if diff != 0: bad += 1
        elif diff % (m * m * r) != 0: bad += 1
    report("G qY_class", n, bad)
    bad = n = 0; worst = 0
    tries = 0
    while n < 2500 and tries < 200000:
        tries += 1
        m = random.randint(2, 300); X, U, al, be = (random.randint(-10 ** 4, 10 ** 4) for _ in range(4))
        r = random.randint(1, 8); p = random.randint(-30, 30)
        if (p * m) % r != 0: continue
        nu = p * m // r
        e0 = (2 * p * X) % m
        if 2 * e0 > m: e0 -= m
        if e0 == 0 or 2 * abs(e0) > m: continue
        k1 = random.randint(0, 100); N = random.randint(0, 3 * m)
        S = sum(ee(Fr(nu * qY(m, X, U, al, be, k1 + i) % m ** 3, m ** 3)) for i in range(N))
        n += 1
        worst = max(worst, abs(S) * abs(e0) / (r * m))
        if abs(S) * abs(e0) > r * m + 1e-6: bad += 1
    report("G drift_bound", n, bad, f"(max ratio {worst:.4f})")

# ---------------------------------------------------------------- H. Freq (ingredients)
def group_H():
    bad = n = 0
    for _ in range(20000):
        b = random.randint(2, 60); p = random.randint(1, 3); Y = random.randint(-10 ** 9, 10 ** 9); n += 1
        if not bdig(b, p, Y) < b: bad += 1
    report("H bdig_lt", n, bad)
    bad = n = 0
    for m in range(2, 7):
        M = m ** 3
        for _ in range(6):
            X, U, al, be = (random.randint(-50, 50) for _ in range(4))
            k1 = random.randint(0, 20); N = random.randint(0, m); h = random.randint(-m, m)
            lhs = sum(ee(h * qLab(m + 1, X, U, al, be, k1 + i) / (m + 1)) for i in range(N))
            rhs = sum(binc(M, 0, j + h / (m + 1)) *
                      sum(ee(Fr(((h + j * (m + 1)) * qY(m, X, U, al, be, k1 + i)) % M, M)) for i in range(N))
                      for j in sres(M))
            n += 1
            if abs(lhs - rhs) > 1e-6: bad += 1
    report("H qsum_expand (every bin, m = 2..6)", n, bad)
    bad = n = 0; worst = 0
    tries = 0
    while n < 1500 and tries < 100000:
        tries += 1
        m = random.randint(2, 400); X, U, al, be = (random.randint(-10 ** 4, 10 ** 4) for _ in range(4))
        nu = random.randint(-10 ** 4, 10 ** 4); A = random.randint(1, 6)
        if any((d * nu * X) % m == 0 for d in range(1, A * A)): continue
        k1 = random.randint(0, 100); N = random.randint(0, m)
        S = sum(ee(Fr(nu * qY(m, X, U, al, be, k1 + i) % m ** 3, m ** 3)) for i in range(N)); n += 1
        worst = max(worst, abs(S) / (m / A + A * A))
        if abs(S) > m / A + A * A + 1e-6: bad += 1
    report("H bin_weyl", n, bad, f"(max ratio {worst:.4f})")
    # freq_lemma, force_relation: the chain of inequalities of BLUEPRINT §5.5, in exact arithmetic,
    # for symbolic sizes: with x = m/A the total of the two tails is at most 24 LL b / A.
    bad = n = 0
    for _ in range(20000):
        LLm = random.randint(2, 4 * 10 ** 9); G = random.randint(1, 10 ** 6); A = random.randint(48 * LLm, 10 ** 13)
        m = 4 * G * G * A ** 7 + random.randint(0, 10 ** 30)
        b = m + 1
        tailA = 6 * LLm * (Fr(m, A) + A * A)                       # (i): sum |c_j| <= 2 LL(m^3) <= 6 LL m
        D1 = m // (G * A * A)                                      # spacing of the bins of one order
        if D1 < 1: bad += 1
        tailB = m * (A * A) * 2 * (Fr(1, A ** 3) + Fr(3 * LLm, D1))  # (ii)
        n += 1
        if not tailA + tailB < Fr(24 * LLm * b, A): bad += 1
        if not 2 * G * A ** 7 <= m: bad += 1                       # uniqueness: G d d' |j - j'| < m
        if not 4 * G * G * A ** 5 < m: bad += 1                    # e0 != 0
        # |p| <= G A^2 (A^3 + 1/2) b / m <= 2 G A^5
        if not G * A * A * (2 * A ** 3 + 1) * b <= 4 * G * A ** 5 * m: bad += 1
        # |theta| = |j + h/b| <= A^3 + 1/2 <= m^3 / 2
        if not 2 * A ** 3 + 1 <= m ** 3: bad += 1
    report("H freq_lemma (the inequalities of its proof, exact, random sizes)", n, bad)

# ---------------------------------------------------------------- I. Binary
def group_I():
    bad = n = 0
    for _ in range(400):
        b = random.randint(20, 80)
        k = random.randint(-(-b // 20), 19 * b // 20)
        S = set(random.sample(range(b), k))
        if random.random() < 0.3: S = set(range(k))                       # an interval
        if random.random() < 0.2: S = {d for d in range(b) if d % 2 == 0}  # a subgroup-like set
        if not (b <= 20 * len(S) and 20 * len(S) <= 19 * b): continue
        F = {h: abs(fsum(b, S, h)) for h in sres(b)}
        W = sum(F.values())
        H = max(1, math.ceil(W / b - 1e-9)); n += 1
        if not any(h != 0 and b <= 32 * H * F[h] + 1e-7 for h in sres(b)): bad += 1
    report("I big_mode", n, bad)
    # chain_fourier: synthetic modes with exactly additive lifts z_h = lam * h (no wrap)
    bad = n = 0
    for _ in range(120):
        b = random.choice([61, 97, 211, 601]); span = b // 8
        S = random.sample(range(-span, span + 1), random.randint(2, 9))
        if 0 not in S: S.append(0)
        lam = complex(random.uniform(-2, 2), random.uniform(-2, 2))
        a = {h: complex(random.uniform(-1, 1), random.uniform(-1, 1)) for h in S}
        z = {h: lam * h for h in S}
        h0 = random.choice(S)
        P = [sum(a[h] * ee(h * d / b) for h in S) for d in range(b)]
        Dv = [sum(z[h] * a[h] * ee(h * d / b) for h in S) for d in range(b)]
        coef = lambda g: sum(g[d] * ee(h0 * d / b).conjugate() for d in range(b)) / b
        lhs = z[h0] * (3 * coef([x ** 2 for x in P]) - 2 * coef([x ** 3 for x in P]))
        rhs = 6 * coef([Dv[d] * (P[d] - P[d] ** 2) for d in range(b)]); n += 1
        if abs(lhs - rhs) > 1e-6 * (1 + abs(lhs)): bad += 1
    report("I chain_fourier (additive lifts)", n, bad)
    # control: the wrapped example b = 5, lifts 1, -2 (NOTES kill rule 3) violates additivity
    b = 5; S = [1, 2]; a = {1: 1.0, 2: 0.7}; z = {1: 1.0, 2: -2.0}; h0 = 2
    hyp = all((i + j - h0) % b != 0 or z[h0] == z[i] + z[j] for i in S for j in S) and \
          all((i + j + k - h0) % b != 0 or z[h0] == z[i] + z[j] + z[k] for i in S for j in S for k in S)
    print(f"[c I control] wrapped example b = 5: hypotheses of chain_fourier hold = {hyp} (must be False)")
    # smooth_idem: with P the sum over S of the coefficients; exact for small data
    bad = n = 0
    for _ in range(200):
        b = random.randint(8, 40); Sf = set(random.sample(range(b), random.randint(1, b - 1)))
        F = {h: fsum(b, Sf, h) for h in sres(b)}
        W = sum(abs(v) for v in F.values()); H = max(4, math.ceil(W / b))
        cut = b / float(H) ** 35
        S = [h for h in sres(b) if abs(F[h]) >= cut]
        P = [sum((F[h].conjugate() / b) * ee(h * d / b) for h in S) for d in range(b)]; n += 1
        if any(abs(x) > H + 1e-7 for x in P): bad += 1
        l2 = sum(abs(x - x * x) ** 2 for x in P) / b
        if float(H) ** 31 * l2 > 1 + 1e-6: bad += 1
    report("I smooth_idem", n, bad)
    # the exponent ledger of the binary obstruction (BLUEPRINT §5.6), with H symbolic: exponents
    bad = 0
    s, kap = 35, 7
    Aexp = s + 1                                    # A = H^36
    checks = [
        (1 + 2 * Aexp, 73),                         # r <= G A^2 = H^73
        (1 + 5 * Aexp, 181),                        # |p| <= 2 G A^5 = 2 H^181
        (2 + 7 * Aexp, 254),                        # 4 G^2 A^7 = 4 H^254 <= m
        (kap + 1 + 5 * Aexp, 188),                  # 5 K G A^5 = 5 H^188 < m
        (181 + 3 * 73, 400),                        # additivity: 8 H^400 < b
        (1 + 2 * 3, 7), (1 + 5 * 3, 16),            # coarse cutoff A' = H^3
        (2 + 7 * 3, 23),
    ]
    for got, want in checks:
        if got != want: bad += 1
    if not (16 + 73 <= 188 and 181 + 7 <= 188): bad += 1     # uniqueness of the two lifts: 4 H^188 < b
    if not 400 < 401 and 254 < 401: bad += 1
    # final scalar step with H >= 1536 (Chain.obstruction: H^7|a| >= 1, H^2|p| >= 1, H^3|p-g| <= 1, H^10|e| <= 1)
    for H in (1536, 10 ** 4, 10 ** 9):
        eta2 = Fr((H + 2) ** 2, H ** 34)                      # ||P - P^2||_2^2 <= (H+2)^2 H^(1-35)
        if not eta2 * H ** 31 <= 1: bad += 1
        # H^3 |p - g| <= H^3 (1 + 2H) eta <= 1  <=  H^6 (1+2H)^2 eta2 <= 1
        if not H ** 6 * (1 + 2 * H) ** 2 * eta2 <= 1: bad += 1
        # H^10 |e| <= H^10 ||D||_2 eta, ||D||_2^2 <= 16 H^7 * H:  H^20 * 16 H^8 * eta2 <= 1
        if not H ** 20 * 16 * H ** 8 * eta2 <= 1: bad += 1
        if not 32 * H <= H ** 2: bad += 1                      # H^2 |L(P)| >= 1
        if not 48 * 32 <= 1536: bad += 1                       # A = H^36 from H >= 1536 LL
        if not 48 * 1024 <= 1536 * 1536: bad += 1              # A' = H^3
    report("I binary ledger (exponents and the scalar step)", len(checks) + 2 + 18, bad)

# ---------------------------------------------------------------- J. Junctions, TwoRun
def group_J():
    bad = n = 0
    for _ in range(3000):
        b = random.randint(2, 30); nn = random.randint(1, 8)
        e = [random.randint(0, 25) for _ in range(nn)]; z = [random.randint(-50, 50) for _ in range(nn)]
        if random.random() < 0.5: e[-1] = 0
        k = random.randint(0, 30); m = b - 1
        tot = sum(zt * b ** et for et, zt in zip(e, z)); n += 1
        if tot != Zhi(b, e, z, k) * b ** (k + 1) + Zlo(b, e, z, k): bad += 1
        q = random.randint(0, 5)
        if all(et + q <= k for et in e if et <= k):
            if abs(Zlo(b, e, z, k)) > sum(abs(x) for x in z) * b ** (k - q): bad += 1
        X, U, A_ = JX(e, z, k), JU(e, z, k), JA(e, z, k)
        if (Zhi(b, e, z, k) - sY(m, X, U, k)) % max(m * m, 1) != 0 and m > 0: bad += 1
        if m > 0 and (Zhi(b, e, z, k) - qY(m, X, U, A_, -(U - 2 * X), k)) % (m ** 3) != 0: bad += 1
        if m == 0 and Zhi(b, e, z, k) != qY(0, X, U, A_, -(U - 2 * X), k): bad += 1
        k1 = random.randint(0, k)
        if all(et <= k1 or k < et for et in e):
            if (JX(e, z, k), JU(e, z, k), JA(e, z, k)) != (JX(e, z, k1), JU(e, z, k1), JA(e, z, k1)): bad += 1
    report("J split_hi_lo, Zlo_bound, Zhi_mod_sq, Zhi_mod_cube, J_const", n, bad)
    bad = n = 0
    for _ in range(20000):
        b = random.randint(2, 40); p = random.randint(1, 3); m = b - 1
        Y = random.randint(-10 ** 8, 10 ** 8); Y2 = Y + random.randint(-5, 5) * m ** p; n += 1
        if bdig(b, p, Y) != bdig(b, p, Y2): bad += 1
        if bdig(b, p, m ** p * random.randint(-9, 9)) != 0: bad += 1
        X, U, al, be = (random.randint(-999, 999) for _ in range(4)); k = random.randint(0, 50)
        if m > 0 and sY(m, X, U, k) % (m * m) == 0 and X % m != 0: bad += 1
        if m > 0 and qY(m, X, U, al, be, k) % (m ** 3) == 0 and X % m != 0: bad += 1
        if (sY(m, X, U, k) - X) % max(m, 1) != 0 or (qY(m, X, U, al, be, k) - X) % max(m, 1) != 0: bad += 1
    report("J bdig_congr, bdig_zero, sLab_zero_phase, qLab_zero_phase", n, bad)

    # the digit lemmas on real two-run words
    stats = dict(words=0, sq=0, cu=0, sqzero=0, cuzero=0, sqfail=0, cufail=0, lenfail=0, expfail=0,
                 absfail=0, generic=0, genericfail=0, lowdiff=0, lowtot=0)
    def run(b, u, v, a, c, use_zhi):
        m = b - 1; L = u + v
        nn = tworun(b, u, v, a, c)
        stats["words"] += 1
        # TwoRun
        if (b - 1) * nn != a * b ** L - (a - c) * b ** v - c or not (b ** (L - 1) <= nn < b ** L):
            stats["expfail"] += 1
        d2 = digits(b, nn ** 2); d3 = digits(b, nn ** 3)
        if not (2 * L - 1 <= len(d2) <= 2 * L and 3 * L - 2 <= len(d3) <= 3 * L): stats["lenfail"] += 1
        e2, z2, e3, z3 = je2(u, v), jz2(a, c), je3(u, v), jz3(a, c)
        if m ** 2 * nn ** 2 != sum(zt * b ** et for et, zt in zip(e2, z2)): stats["expfail"] += 1
        if m ** 3 * nn ** 3 != sum(zt * b ** et for et, zt in zip(e3, z3)): stats["expfail"] += 1
        if sum(abs(x) for x in z2) > (2 * m) ** 2 or sum(abs(x) for x in z3) > (2 * m) ** 3: stats["absfail"] += 1
        for (p, dd, e, z) in ((2, d2, e2, z2), (3, d3, e3, z3)):
            for k in range(len(dd)):
                free = all(et + p + 1 <= k for et in e if et <= k)
                X, U = JX(e, z, k), JU(e, z, k)
                if p == 2:
                    lab = sLab(b, X, U, k); Yk = sY(m, X, U, k)
                else:
                    A_ = JA(e, z, k); lab = qLab(b, X, U, A_, -(U - 2 * X), k); Yk = qY(m, X, U, A_, -(U - 2 * X), k)
                if not free:
                    stats["lowtot"] += 1
                    if dd[k] != lab: stats["lowdiff"] += 1
                    continue
                ok = (dd[k] == lab) or (dd[k] == b - 1 and lab == 0 and X % m == 0)
                key = "sq" if p == 2 else "cu"
                stats[key] += 1
                if Yk % (m ** p) == 0:
                    stats[key + "zero"] += 1
                    if dd[k] not in (0, b - 1): ok = False
                if not ok: stats[key + "fail"] += 1
                if use_zhi:
                    # dig_of_junctions itself, with Zhi
                    Z = Zhi(b, e, z, k); stats["generic"] += 1
                    if Z % (m ** p) != 0:
                        if dd[k] != bdig(b, p, Z): stats["genericfail"] += 1
                    elif dd[k] not in (0, b - 1): stats["genericfail"] += 1
    for (b, u, v, a, c) in words(list(range(3, 26)), 12): run(b, u, v, a, c, True)
    for (b, u, v, a, c) in words([50, 64, 97, 128, 211, 361, 500, 730, 1001, 1024], 24): run(b, u, v, a, c, True)
    for (b, u, v, a, c) in words([2000, 3001, 5041, 9994, 30031, 65537, 99994, 100000], 12, maxL=60): run(b, u, v, a, c, False)
    # every two-run number in small bases
    for b in range(3, 9):
        for u, v in product(range(1, 5), repeat=2):
            for a in range(1, b):
                for c in range(b):
                    run(b, u, v, a, c, True)
    report("J TwoRun, tworun_len, tworun_exp2, tworun_exp3, jz2_abs, jz3_abs", stats["words"],
           stats["lenfail"] + stats["expfail"] + stats["absfail"])
    report("J sq_dig", stats["sq"], stats["sqfail"], f"({stats['sqzero']} zero phases)")
    report("J cube_dig", stats["cu"], stats["cufail"], f"({stats['cuzero']} zero phases)")
    report("J dig_of_junctions (with Zhi)", stats["generic"], stats["genericfail"])
    print(f"[c J control] positions within p + 1 of a junction: the label differs from the digit in "
          f"{stats['lowdiff']} of {stats['lowtot']} (the trimming is needed)")

    # the values of X
    bad = n = 0
    for _ in range(6000):
        u, v = random.randint(0, 30), random.randint(0, 30)
        if random.random() < 0.3: v = random.randint(0, 3)
        if random.random() < 0.3: u = random.randint(0, 3)
        a, c = random.randint(0, 50), random.randint(0, 50)
        L = u + v; w = min(u, v)
        X3 = lambda k: JX(je3(u, v), jz3(a, c), k); X2 = lambda k: JX(je2(u, v), jz2(a, c), k)
        for k in range(0, 3 * L + 2):
            n += 1
            if L + v <= k < 2 * L and X2(k) != a ** 2: bad += 1
            if k < v and X2(k) != -c ** 2: bad += 1
            if 2 * L + v <= k < 3 * L and X3(k) != a ** 3: bad += 1
            if k < v and X3(k) != c ** 3: bad += 1
            if v <= k < v + w and X3(k) != c ** 2 * (3 * a - 2 * c): bad += 1
            if 2 * L + v <= k + w and k < 2 * L + v and X3(k) != a ** 2 * (3 * c - 2 * a): bad += 1
            if 3 * v <= k < L and X3(k) != a ** 3: bad += 1
            if L + 2 * v <= k < 2 * L and X3(k) != -2 * a ** 3: bad += 1
            if v + u <= k < 2 * v and X3(k) != -2 * c ** 3: bad += 1
            if 2 * L <= k < 3 * v and X3(k) != c ** 3: bad += 1
    report("J X2_top, X2_bot, X3_top, X3_bot, X3_mid_lo, X3_mid_hi, X3_gap_hi1, X3_gap_hi2, "
           "X3_gap_lo1, X3_gap_lo2", n, bad)
    # X3_form: coefficient vectors of the ten junction coefficients as cubic forms (x0 a^3 + x1 a^2 c + x2 a c^2 + x3 c^3)
    forms = [(1, 0, 0, 0), (-3, 3, 0, 0), (3, -6, 3, 0), (-1, 3, -3, 1), (0, -3, 0, 0), (0, 6, -6, 0),
             (0, -3, 6, -3), (0, 0, 3, 0), (0, 0, -3, 3), (0, 0, 0, -1)]
    bad = n = 0
    for _ in range(300):
        a, c = random.randint(-40, 40), random.randint(-40, 40)
        for f, zt in zip(forms, jz3(a, c)):
            n += 1
            if f[0] * a ** 3 + f[1] * a * a * c + f[2] * a * c * c + f[3] * c ** 3 != zt: bad += 1
    if sum(sum(abs(x) for x in f) for f in forms) != 64: bad += 1
    for _ in range(3000):
        u, v, a, c = random.randint(0, 9), random.randint(0, 9), random.randint(0, 30), random.randint(0, 30)
        k = random.randint(0, 3 * (u + v) + 1)
        xs = [sum(f[i] for f, et in zip(forms, je3(u, v)) if k < et) for i in range(4)]; n += 1
        if xs[0] * a ** 3 + xs[1] * a * a * c + xs[2] * a * c * c + xs[3] * c ** 3 != JX(je3(u, v), jz3(a, c), k): bad += 1
        if sum(abs(x) for x in xs) > 64: bad += 1
    report("J X3_form", n, bad)

# ---------------------------------------------------------------- K. Blocks
def group_K():
    bad = n = 0
    for _ in range(4000):
        m = random.randint(2, 80); X, U = random.randint(-10 ** 4, 10 ** 4), random.randint(-10 ** 4, 10 ** 4)
        if random.random() < 0.2: X = m * random.randint(-9, 9)
        k1 = random.randint(0, 60)
        # the witnesses of BLUEPRINT §4.4
        rho = X % m
        B = ((X // m) + U - (k1 + 1) * X) % m
        s = (-X) % m; y0 = m - rho
        n += 1
        if any(sLab(m + 1, X, U, k1 + i) != linLab(m, B, s, y0, i) for i in range(2 * m + 3)): bad += 1
        if math.gcd(s, m) != igcd(X, m): bad += 1
    report("K sLab_linear (explicit B, s, y0), gcd_step", n, bad)
    bad = n = 0
    for _ in range(6000):
        m = random.randint(2, 60); X, U, al, be = (random.randint(-10 ** 4, 10 ** 4) for _ in range(4))
        q = random.randint(1, 12)
        if (q * X) % m != 0:
            g = m // math.gcd(q, m)          # make m | q X
            X = g * random.randint(-30, 30)
        k0 = random.randint(0, 40)
        Y0 = qY(m, X, U, al, be, k0) % m ** 3
        rho0 = Y0 % (m * m); B = Y0 // (m * m)
        s = (q * be + X * q * k0 + X * choose2(q) - (q * X) // m) % m
        y0 = (m ** 3 + m * m - 1 - (m + 1) * rho0) // (m * m)
        n += 1
        if any(qLab(m + 1, X, U, al, be, k0 + q * i) != linLab(m, B, s, y0, i) for i in range(2 * m + 3)): bad += 1
    report("K qLab_linear (explicit B, s, y0)", n, bad)
    bad = n = 0
    for _ in range(2500):
        nn = random.randint(1, 10); q = random.randint(0, 5); ln = random.randint(0, 70)
        e = [random.randint(0, 60) for _ in range(nn)]; e[random.randrange(nn)] = 0
        z = [random.randint(-9, 9) for _ in range(nn)]
        vals = sorted(set(e)); n += 1
        blocks = {eps: blk(e, q, ln, eps) for eps in vals}
        for eps, B in blocks.items():
            if B and B != list(range(B[0], B[0] + len(B))): bad += 1          # blk_interval
            for k in B:
                if (JX(e, z, k), JU(e, z, k), JA(e, z, k)) != (JX(e, z, eps), JU(e, z, eps), JA(e, z, eps)): bad += 1
                if not all(et + q <= k for et in e if et <= k): bad += 1
        for e1 in vals:
            for e2 in vals:
                if e1 != e2 and set(blocks[e1]) & set(blocks[e2]): bad += 1
        unc = [k for k in range(ln) if all(k not in blocks[eps] for eps in vals)]
        if len(unc) > q * nn: bad += 1
        eps = random.randint(0, 65)                                           # blk_interval for any eps
        B = blk(e, q, ln, eps)
        if B and B != list(range(B[0], B[0] + len(B))): bad += 1
    report("K blk_const, blk_free, blk_interval, blk_disjoint, blk_cover", n, bad)
    bad = n = 0
    for (b, u, v, a, c) in list(words(list(range(3, 40)), 12)) + list(words([64, 100, 257, 1000], 24)):
        nn = tworun(b, u, v, a, c); L = u + v; w = min(u, v)
        l2 = len(digits(b, nn ** 2)); l3 = len(digits(b, nn ** 3)); n += 1
        e2, e3 = je2(u, v), je3(u, v)
        c2 = lambda eps: len(blk(e2, 3, l2, eps)); c3 = lambda eps: len(blk(e3, 4, l3, eps))
        if not (u <= c2(L + v) + 4 and u <= c3(2 * L + v) + 6): bad += 1
        if not (v <= c2(0) + 3 and v <= c3(0) + 4): bad += 1
        if not (w <= c3(v) + 4 and w <= c3(2 * L + v - w) + 4): bad += 1
        if 2 * v < u and not 3 * L <= c3(3 * v) + c3(L + 2 * v) + c3(2 * L + v) + 6 * v + 14: bad += 1
        if 2 * u < v and not 3 * L <= c3(0) + c3(v + u) + c3(2 * L) + 6 * u + 14: bad += 1
    report("K end_hi, end_lo, mid_blocks, short_blocks_hi, short_blocks_lo", n, bad)
    # nice_sum, nice_extreme on the one nice two-run number (b = 10, n = 69) and on synthetic
    b, nn = 10, 69
    w2, w3 = digits(b, nn ** 2), digits(b, nn ** 3)
    ok = sorted(w2 + w3) == list(range(10)) and sum(1 for x in w2 + w3 if x in (0, b - 1)) <= 2
    print(f"[c K nice_sum, nice_extreme] b = 10, n = 69: word is a permutation and has at most two extreme digits: {ok}")
    if not ok: FAILS.append("K nice")

# ---------------------------------------------------------------- L. Long case algebra, and the ledgers
def group_L():
    bad = n = 0
    for _ in range(40000):
        m = random.randint(1, 5000); a, c, q = (random.randint(-10 ** 4, 10 ** 4) for _ in range(3))
        U = q * a ** 3 + m * random.randint(-3, 3); V = q * c ** 3 + m * random.randint(-3, 3)
        if random.random() < 0.5:
            U = (q * a ** 3) % m; V = (q * c ** 3) % m
            if 2 * U > m: U -= m
            if 2 * V > m: V -= m
        g = igcd(c * c * (3 * a - 2 * c), m); n += 1
        if (V * V * (27 * U - 8 * V)) % g != 0: bad += 1
        g7 = igcd(a * a * (3 * c - 2 * a), m)              # the mirror, by exchanging (a, U) and (c, V)
        if (U * U * (27 * V - 8 * U)) % g7 != 0: bad += 1
        if U != 0 and V * V * (27 * U - 8 * V) == 0 and U * U * (27 * V - 8 * U) == 0: bad += 1
    report("L mixed_gcd (and its mirror), mixed_ne", n, bad)
    bad = n = 0
    for _ in range(6000):
        m = random.randint(1, 3000); u, v = random.randint(0, 8), random.randint(0, 8)
        a, c = random.randint(0, 60), random.randint(0, 60); D = random.randint(-10 ** 3, 10 ** 3)
        mon = [a ** 3, a * a * c, a * c * c, c ** 3]
        r = [(D * x) % m for x in mon]
        r = [x - m if 2 * x > m else x for x in r]
        Rb = max(abs(x) for x in r)
        k = random.randint(0, 3 * (u + v) + 1)
        forms = [(1, 0, 0, 0), (-3, 3, 0, 0), (3, -6, 3, 0), (-1, 3, -3, 1), (0, -3, 0, 0), (0, 6, -6, 0),
                 (0, -3, 6, -3), (0, 0, 3, 0), (0, 0, -3, 3), (0, 0, 0, -1)]
        xs = [sum(f[i] for f, et in zip(forms, je3(u, v)) if k < et) for i in range(4)]
        E = sum(x * ri for x, ri in zip(xs, r)); n += 1
        if abs(E) > 64 * Rb or (D * JX(je3(u, v), jz3(a, c), k) - E) % m != 0: bad += 1
    report("L form_relation", n, bad)
    # Lift.allFour (reused): the four congruences, with the roles exchanged as well
    bad = n = 0
    for _ in range(20000):
        m = random.randint(1, 4000); a, c, q, r = (random.randint(-300, 300) for _ in range(4))
        U = (q * a ** 3) % m; V = (q * c ** 3) % m; K = (r * (3 * a * c * c - 2 * c ** 3)) % m
        B = 3 * q * r; T = q * K + 2 * r * V; D = B * B * V; Z = 3 * r * B * V; n += 1
        if (D * a ** 3 - Z * U) % m or (D * a * a * c - q * T * T) % m or (D * a * c * c - B * V * T) % m \
           or (D * c ** 3 - Z * V) % m: bad += 1
    report("L Lumen.Lift.allFour (as used)", n, bad)
    # gcd_cube_le
    bad = n = 0
    for _ in range(40000):
        x = random.randint(-10 ** 5, 10 ** 5); m = random.randint(0, 10 ** 5); n += 1
        if igcd(x ** 3, m) > igcd(x ** 2, m) ** 2: bad += 1
    report("L gcd_cube_le", n, bad)

    # ---- the ledger of BLUEPRINT §6: exponents of T, exact
    bad = 0; cnt = 0
    def chk(cond):
        nonlocal bad, cnt
        cnt += 1
        if not cond: bad += 1
    sig = 37
    # polylog absorption at LL >= 3*10^9, T = LL^4, b/m <= 2
    for LLm in (3 * 10 ** 9, 3 * 10 ** 9 + 1, 10 ** 12, 10 ** 30):
        T = LLm ** 4
        chk(400000 * LLm ** 3 <= T)
        # forcing against the anchor: W <= 64 LL^2 b, NB >= b/11, N >= b/11  =>  A = T works (short case)
        # 48 LL b * 64 LL^2 b <= A * (b/11)^2   <=   48*64*121 LL^3 <= A
        chk(48 * 64 * 121 * LLm ** 3 <= T)
        # long case: NB >= b/11, N >= m/(2 T^37) - 8 >= m/(3 T^37):  48*64*11*3*2 LL^3 T^37 <= A = T^38  (b <= 2m)
        chk(48 * 64 * 11 * 3 * 2 * LLm ** 3 <= T)
        chk(1536 * LLm <= T)
        chk(3 + 64 * LLm ** 2 * (6 + 10) <= T)                       # W(f) in the short case, q = 1
    # short case, H = T
    chk(4 * 121 * 121 <= 10 ** 36)             # 4 G^2 A^7 <= m with G = 121, A = T: needs T^8 <= m, 4*121^2 <= T
    chk(4 * 121 <= 10 ** 36)                   # q <= 4 G A^5 <= T^6
    chk(2 * 121 <= 10 ** 36)                   # 2|tau| <= 242 T^3 <= T^6 ; gcd(-2x^3, m) <= 242 <= T
    chk(6 <= 7)                                # relations at height H^7 = T^7
    chk(35 + 2 <= sig)                         # |R| <= 6w + 74: 2 (6w + 74) T^35 <= b  from  w T^37 <= m
    # long case
    g2 = 2 * sig                                # gcd(x^3, m) <= 4 T^74
    A2 = sig + 1                                # A2 = T^38
    chk(g2 == 74 and A2 == 38)
    chk(2 * g2 + 7 * A2 + 1 == 415)             # 4 (4T^74)^2 T^266 = 64 T^414 <= T^415 <= m
    q1 = g2 + 5 * A2 + 1; t1 = g2 + 3 * A2 + 1  # q_i <= 16 T^264 <= T^265, |tau_i| <= 4 T^188 <= T^189
    chk(q1 == 265 and t1 == 189)
    qq = 2 * q1; UV = q1 + t1
    chk(qq == 530 and UV == 454)
    G3 = 3 * UV + 1                             # 35 T^1362 <= T^1363
    chk(G3 == 1363)
    chk(2 * G3 + 7 * A2 + 1 == 2993)            # 4 G3^2 A2^7 <= T^2993 <= m
    r3 = G3 + 5 * A2 + 1; K3 = G3 + 3 * A2
    chk(r3 == 1554 and K3 == 1477)
    Bx = qq + r3 + 1; Cx = max(qq + K3, r3 + UV + 1) + 1
    chk(Bx == 2085 and Cx == 2010)
    Dx = 2 * Bx + UV; Zx = 1 + r3 + Bx + UV
    chk(Dx == 4624 and Zx == 4094)
    ent = max(Zx + UV, qq + 2 * Cx, Bx + UV + Cx)
    chk(ent == 4550)
    chk(Dx + g2 + 1 < 2000000)                  # end blocks: |D| gcd(x^3, m) < m
    Hx = 4630
    chk(Dx <= Hx and ent + 1 <= Hx)             # |D| <= H, 64 R <= T^(ent+1) <= H: relation and gcd at height H
    chk(Dx + 3 <= Hx)                           # W(f) <= (3 + 64 LL^2 (6 + 10 T^4624)) b <= T^4630 b
    chk(Hx * 401 <= 2000000)                    # H^401 <= T^2000000 <= m
    chk(35 * Hx + 1 <= 2000000)                 # 2 * 60 * H^35 <= b
    report("L ledger (BLUEPRINT §6)", cnt, bad, f"(H = T^{Hx}, H^401 = T^{Hx * 401})")

def main():
    group_A(); group_B(); group_C(); group_D(); group_E(); group_F(); group_G(); group_H()
    group_I(); group_J(); group_K(); group_L()
    print("FAILED GROUPS:", FAILS if FAILS else "none")

if __name__ == "__main__":
    main()
