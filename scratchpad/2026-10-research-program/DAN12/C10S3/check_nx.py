#!/usr/bin/env python3
"""check_nx.py -- numerical checks for PROOF-NX.md (Theorem S3^x: n uniform on an interval).

Run:  timeout 300 nice -n 19 python3 -I -u check_nx.py > check_nx_out.txt
Sections:
  [P]  every changed inequality of PROOF-NX §3 at extreme parameters (A, L = log2 b, kappa0)
  [1]  padded-string product formula and exact inversion (S3 Lemma 2.2) at toy size, intervals
       not at a length boundary, including a sub-interval {m1+1..m2}
  [2]  Lemma 4.6^x size condition M^3 >= b^(w - kappa0), exact integers (Newton cube roots)
  [3]  class counts: (b-1) nu_I(s) in R(s)[1 -+ (b-1)/M], exact fractions
  [4]  the centre: 3 log_b m in [w-1, w) and the window inclusion
  [5]  sanity: TV distance between the law of s3 on [1, m] and (b-1) nu_m(s) U_w(s),
       b = 7, 8 exact, b = 67 exact/sampled
"""
import cmath
import math
import random
import sys
import time
from fractions import Fraction

T0 = time.time()
FAIL = []


def ok(cond, msg):
    if not cond:
        FAIL.append(msg)
        print("  FAIL:", msg)


def icbrt(x):
    """floor(x^(1/3)) for integer x >= 0, Newton iteration in exact integers."""
    if x < 0:
        raise ValueError
    if x < 2:
        return x
    r = 1 << ((x.bit_length() + 2) // 3)  # r >= cbrt(x)
    while True:
        s = (2 * r + x // (r * r)) // 3
        if s >= r:
            break
        r = s
    while r ** 3 > x:
        r -= 1
    while (r + 1) ** 3 <= x:
        r += 1
    return r


def ndigits(x, b):
    """number of base-b digits of x >= 1 (exact)."""
    w, p = 0, 1
    while p <= x:
        p *= b
        w += 1
    return w


def digits(x, b, w):
    out = []
    for _ in range(w):
        x, d = divmod(x, b)
        out.append(d)
    assert x == 0
    return out


# ----------------------------------------------------------------------------------------------
print("[P] changed inequalities (PROOF-NX §3), A grid x L grid x kappa0 = 1..10")
# B0: zero of f(x) = x - 1164 ln(x + 4) beyond 1160 (PROOF-PRIMES §0); b >= B0 <=> L >= x0/ln 2
lo, hi = 1160.0, 20000.0
for _ in range(200):
    mid = (lo + hi) / 2
    if mid - 1164 * math.log(mid + 4) < 0:
        lo = mid
    else:
        hi = mid
LB0 = hi / math.log(2)
print("  log2 B0 = %.6f" % LB0)
C1362 = 4 * 2 ** (1 / 3) / (1 - 2 ** (-2 / 3))
print("  4*2^(1/3)/(1-2^(-2/3)) = %.6f (<= 13.62)" % C1362)
ok(C1362 <= 13.62, "13.62")
Agrid = [1, 1.0001, 1.3, 1.9999, 2, 3.7, 5, 10, 47.2, 100, 1e3, 1e6, 1e9]
Lgrid = [LB0, 15599, 40000, 1e6, 1e9]
worst = {}


def upd(key, val):
    if key not in worst or val < worst[key]:
        worst[key] = val


for A in Agrid:
    a = math.ceil(A)
    m0 = math.ceil(1.8 * A) + 4
    K1 = 78 * m0 + 1
    K2 = 232 * m0 + 1
    D = 311 * m0 + 3 * a + 5
    c1 = 17 * (m0 / 3 + 1.2 * A + 2)
    for L in Lgrid:
        lnb = L * math.log(2)
        G = lnb + 4
        logbG = math.log(G) / lnb
        ok(logbG <= 1 / 1164, "(K) at L=%g" % L)
        upd("(K): 1/1164 - log_b G", 1 / 1164 - logbG)
        p0 = math.ceil(481 / L + 156 * m0)
        for k0 in range(1, 11):
            K2p = K2 + k0
            # Q_T0 <= b^K1, V'_T0 = 2^711 b^(232 m0 + k0) <= b^K2'
            upd("K1 - log_b Q_T0", K1 - (240 / L + 78 * m0))
            upd("K2' - log_b V'_T0", K2p - (711 / L + 232 * m0 + k0))
            # s0' = ceil(log_b(2V'+1)) <= ceil(log_b(3V')) = 232 m0 + k0 + 1, because 0 < (711+log2 3)/L <= 1
            # (checked as a real inequality; float ceil of 232m0 + 1e-6 at m0 ~ 1e9 is not reliable)
            ok(0 < (711 + math.log2(3)) / L <= 1 and 0 < 481 / L <= 1, "s0', p0 fractional parts")
            s0 = 232 * m0 + k0 + 1
            p0 = 156 * m0 + 1
            upd("D - s0'", D - s0)
            upd("2D - (p0 + s0')", 2 * D - p0 - s0)
            # p_T + s_T <= 3 + k0 + 388 log_b T: constants (481 + 711 + log2 3)/L <= 1
            upd("1 - (1192+log2 3)/L", 1 - (481 + 711 + math.log2(3)) / L)
            # kernel separation and (tau)
            upd("D - (K1 + K2' + 2)", D - (K1 + K2p + 2))
            upd("D - (K2' + 4)", D - (K2p + 4))
            upd("D - (K1 + 1)", D - (K1 + 1))
            # (i): D - K2' >= 2.2A + m0/3 + 3 and log_b(2 pi) <= 1
            upd("(i): D-K2' - (2.2A+m0/3+3)", (D - K2p) - (2.2 * A + m0 / 3 + 3))
            # E_small: log_b 13.62 + 1 + (3+k0)/1164 - 2m0/3 <= -1.2A - 1.5
            es = math.log(13.62) / lnb + 1 + (3 + k0) / 1164 - 2 * m0 / 3
            upd("E_small: (-1.2A-1.5) - exponent", (-1.2 * A - 1.5) - es)
            # E_big: log_b 12 + (388 m0 + k0 + 2)/1164 - m0/3 - 1.2A - 2 <= -1.2A - 1.5
            eb = math.log(12) / lnb + (388 * m0 + k0 + 2) / 1164 - m0 / 3 - 1.2 * A - 2
            upd("E_big: (-1.2A-1.5) - exponent", (-1.2 * A - 1.5) - eb)
            # same two with the actual log_b G instead of 1/1164
            es2 = math.log(13.62) / lnb + 1 + (3 + k0) * logbG - 2 * m0 / 3
            eb2 = math.log(12) / lnb + (388 * m0 + k0 + 2) * logbG - m0 / 3 - 1.2 * A - 2
            upd("E_small (actual G)", (-1.2 * A - 1.5) - es2)
            upd("E_big (actual G)", (-1.2 * A - 1.5) - eb2)
        # (ii), (iii) of S3 §7.2 are unchanged (D unchanged); re-check (iii) at w = W_low
        Wlow = 2 * D + (K1 + 2) * math.ceil(c1 * L)
        Mp = Wlow - 2 * D
        upd("(iii): M' - (K1+4+m0/3+1.2A)", Mp - (K1 + 4 + m0 / 3 + 1.2 * A))
        upd("log_b(2pi) <= 1", 1 - math.log(2 * math.pi) / lnb)
for k, v in sorted(worst.items()):
    print("  min over grid of %-34s = %.6g" % (k, v))
    ok(v >= 0, k)
# the extreme case of the kernel separation: A = 1, kappa0 = 10 gives equality D = K1 + K2' + 2
m0 = 6
print("  A=1, kappa0=10: D=%d, K1+K2'+2=%d (equality is the extreme)" % (311 * m0 + 8, 78 * m0 + 1 + 232 * m0 + 11 + 2))
# (b-1)/M <= b^(1+(k0-w)/3) <= 1e-3 at w >= 3.5e12 (the w forced by lambda <= 1e-3); also >= W_low(1,B0)
for k0 in (1, 4, 10):
    for w in (6.49e8, 3.5e12):
        e = (1 + (k0 - w) / 3) * LB0 * math.log10(2)
        print("  kappa0=%d, w=%.3g: log10 b^(1+(k0-w)/3) <= %.4g" % (k0, w, e))
        ok(e < -3, "class-count error")

# ----------------------------------------------------------------------------------------------
print("\n[1] padded product formula and exact inversion (toy sizes)")


def e(x):
    return cmath.exp(2j * math.pi * x)


def phi1(t, b):
    return sum(e(-d * t) for d in range(b)) / b


def mu(y, b):
    return phi1(-y, b)


def Uexact(N, b):
    """U_N(x) for x = 0..N(b-1), exact Fractions."""
    u = [Fraction(1)]
    for _ in range(N):
        v = [Fraction(0)] * (len(u) + b - 1)
        for i, x in enumerate(u):
            if x:
                for d in range(b):
                    v[i + d] += x
        u = [x / b for x in v]
    return u


def toy(b, w, m1, m2, D, seed):
    rng = random.Random(seed)
    I = list(range(m1 + 1, m2 + 1))
    M = len(I)
    assert ndigits(m2 ** 3, b) == w
    npad = sum(1 for n in I if n ** 3 < b ** (w - 1))
    Mp = w - 2 * D
    edge = list(range(D)) + list(range(w - D, w))
    mid = list(range(D, w - D))
    dig = {n: digits(n ** 3, b, w) for n in I}
    s3 = {n: sum(dig[n]) for n in I}
    sedge = {n: sum(dig[n][i] for i in edge) for n in I}
    for n in I:
        ok(s3[n] % (b - 1) == (n ** 3) % (b - 1), "Lemma 2.0 padded")
    bw = b ** w
    # Z(h) = E_{n in I} e(h n^3 / b^w)
    cub = [n ** 3 % bw for n in I]
    Z = [sum(e(h * c / bw) for c in cub) / M for h in range(bw)]
    # phi1 table at the b^w points j/b^w (b^i h mod b^w)
    ph_cache = {}

    def ph(t_num, c):  # phi1(t_num/b^w - c)
        key = (t_num, c)
        if key not in ph_cache:
            ph_cache[key] = phi1(t_num / bw - c, b)
        return ph_cache[key]

    err_chi = 0.0
    for _ in range(2):
        th = rng.random()
        direct = sum(e(th * s3[n]) for n in I) / M
        tot = 0j
        for h in range(bw):
            pr = 1
            for i in range(w):
                pr *= phi1((b ** i * h % bw) / bw - th, b)
            tot += pr * Z[h]
        err_chi = max(err_chi, abs(direct - tot))
    err_J = 0.0
    th = rng.random()
    for J in range(b - 1):
        xJ = J / (b - 1)
        muJ = mu(th - xJ, b)
        direct = muJ ** Mp * sum(e((th - xJ) * sedge[n]) * e(J * n ** 3 / (b - 1)) for n in I) / M
        tot = 0j
        for h in range(bw):
            pr = 1
            for i in edge:
                pr *= phi1((b ** i * h % bw) / bw - th, b)
            for i in mid:
                pr *= muJ * phi1((b ** i * h % bw) / bw - xJ, b)
            tot += pr * Z[h]
        err_J = max(err_J, abs(direct - tot))
    # Lemma 2.2: average over P equispaced theta is exact for frequencies |k| < P
    UM = Uexact(Mp, b)
    smax = w * (b - 1)
    P = 2 * smax + 3
    err_inv = 0.0
    chimod = []
    for q in range(P):
        th = q / P
        tot = 0j
        for J in range(b - 1):
            xJ = J / (b - 1)
            tot += mu(th - xJ, b) ** Mp * sum(e((th - xJ) * sedge[n]) * e(J * n ** 3 / (b - 1)) for n in I) / M
        chimod.append(tot)
    for s in range(smax + 1):
        lhs = sum(chimod[q] * e(-q * s / P) for q in range(P)) / P
        rhs = Fraction(0)
        for n in I:
            if (n ** 3 - s) % (b - 1) == 0:
                v = s - sedge[n]
                if 0 <= v < len(UM):
                    rhs += UM[v]
        rhs = (b - 1) * rhs / M
        err_inv = max(err_inv, abs(lhs - float(rhs)))
    print("  b=%d w=%d I={%d..%d} (M=%d, %d cubes padded) D=%d: |chi-sum|=%.1e  max_J|chi_J-sum|=%.1e  "
          "Lemma 2.2 max err=%.1e" % (b, w, m1 + 1, m2, M, npad, D, err_chi, err_J, err_inv))
    ok(npad > 0, "padding exercised")
    ok(err_chi < 1e-9 and err_J < 1e-9 and err_inv < 1e-9, "toy identities b=%d" % b)


toy(7, 5, 0, 20, 1, 1)    # w = 5: 2401 <= m^3 < 16807 iff 14 <= m <= 25
toy(8, 4, 0, 11, 1, 2)    # 512 <= m^3 < 4096 iff 8 <= m <= 15
toy(5, 6, 0, 19, 1, 3)    # 3125 <= m^3 < 15625 iff 15 <= m <= 24
toy(7, 5, 6, 20, 1, 4)    # sub-interval {7..20}
toy(5, 6, 0, 19, 2, 5)    # D = 2, M' = 2

# ----------------------------------------------------------------------------------------------
print("\n[2] Lemma 4.6^x size: M^3 >= b^(w - kappa0), exact integers")
rng = random.Random(11)
bases = [7, 8, 67, 81, 125, 127, 243, 343, 1021, 65537, 3 ** 20]
cnt = 0
for b in bases:
    for w in list(range(1, 41)) + [60, 90, 150]:
        lo_m = icbrt(b ** (w - 1) - 1) + 1 if w > 1 else 1   # least m with m^3 >= b^(w-1)
        hi_m = icbrt(b ** w - 1)                              # largest m with m^3 < b^w
        if lo_m > hi_m:
            continue
        ok(lo_m ** 3 >= b ** (w - 1) and (lo_m - 1) ** 3 < b ** (w - 1), "icbrt lo")
        ok(hi_m ** 3 < b ** w and (hi_m + 1) ** 3 >= b ** w, "icbrt hi")
        cands = {lo_m, hi_m} | {rng.randint(lo_m, hi_m) for _ in range(5)}
        for m2 in cands:
            ok(ndigits(m2 ** 3, b) == w, "w")
            # [1, m2]: kappa0 = 1
            ok(m2 ** 3 * b >= b ** w, "kappa0=1")
            # sub-interval with M >= m2/b (least such M = ceil(m2/b)): kappa0 = 4
            Mmin = -(-m2 // b)
            ok(Mmin ** 3 * b ** 4 >= b ** w, "kappa0=4")
            cnt += 1
print("  %d (b, w, m2) cases, b in %s, w <= 150, m2 at both ends of each length class: all hold" % (cnt, bases[:-1] + ["3^20"]))

# ----------------------------------------------------------------------------------------------
print("\n[3] class counts: (b-1) nu_I(s) in R(s)[1 -+ (b-1)/M] (exact)")
for b in (7, 8, 67, 125, 128):
    for (m1, m2) in [(0, 1000), (0, 12345), (17, 4321), (0, 99999), (500, 777)]:
        M = m2 - m1
        cls = [0] * (b - 1)
        for n in range(m1 + 1, m2 + 1):
            cls[n % (b - 1)] += 1
        ok(all(abs(c - Fraction(M, b - 1)) < 1 for c in cls), "class count")
        worst_rel = Fraction(0)
        for s in range(b - 1):
            R = sum(1 for c in range(b - 1) if (c ** 3 - s) % (b - 1) == 0)
            nu = Fraction(sum(cls[c] for c in range(b - 1) if (c ** 3 - s) % (b - 1) == 0), M)
            if R == 0:
                ok(nu == 0, "nu=0")
            else:
                rel = abs((b - 1) * nu / R - 1)
                worst_rel = max(worst_rel, rel)
                ok(rel <= Fraction(b - 1, M), "nu bound")
        print("  b=%4d I={%d..%d}: max |(b-1)nu/R - 1| = %.3e <= (b-1)/M = %.3e" % (b, m1 + 1, m2, float(worst_rel), (b - 1) / M))

# ----------------------------------------------------------------------------------------------
print("\n[4] centre: 3 log_b m in [w-1, w); c_w - (3/2)(b-1)log_b m in (0, (b-1)/2]")
rng = random.Random(4)
mx = 0.0
for b in (7, 8, 67, 1021):
    for _ in range(2000):
        m = rng.randint(2, 10 ** rng.randint(1, 30))
        w = ndigits(m ** 3, b)
        ok(b ** (w - 1) <= m ** 3 < b ** w, "digits")
        gap = w - 3 * math.log(m) / math.log(b)   # in (0, 1] up to float error
        mx = max(mx, gap)
        ok(-1e-9 < gap <= 1 + 1e-9, "centre gap")
print("  8000 random m: w - 3 log_b m in (0, 1] (max %.6f)" % mx)

# ----------------------------------------------------------------------------------------------
print("\n[5] sanity: TV( law of s3 on [1,m], (b-1) nu_m(s) U_w(s) )")


def Ufloat(N, b):
    u = [1.0]
    for _ in range(N):
        L = len(u)
        pre = [0.0]
        for x in u:
            pre.append(pre[-1] + x)
        v = []
        for t in range(L + b - 1):
            lo_, hi_ = max(0, t - b + 1), min(L - 1, t)
            v.append((pre[hi_ + 1] - pre[lo_]) / b)
        u = v
    return u


def make_ds(b, k):
    """digit sums of 0..b^k - 1, base b."""
    T = [0] * (b ** k)
    for x in range(1, b ** k):
        T[x] = T[x // b] + x % b
    return T


def s3_fn(b):
    k = 3 if b > 16 else 6
    T = make_ds(b, k)
    B = b ** k

    def f(x):
        s = 0
        while x:
            x, r = divmod(x, B)
            s += T[r]
        return s
    return f


def tv_case(b, w, ratio, nsamp, seed):
    lo_m = icbrt(b ** (w - 1) - 1) + 1
    hi_m = icbrt(b ** w - 1)
    m = min(hi_m, max(lo_m, icbrt(int(ratio ** 3 * b ** (w - 1)))))
    ok(ndigits(m ** 3, b) == w, "tv w")
    f = s3_fn(b)
    cnt = [0] * (w * (b - 1) + 1)
    if nsamp is None or nsamp >= m:
        for n in range(1, m + 1):
            cnt[f(n ** 3)] += 1
        N = m
        mode = "exact"
    else:
        rng = random.Random(seed)
        for _ in range(nsamp):
            n = rng.randint(1, m)
            cnt[f(n ** 3)] += 1
        N = nsamp
        mode = "sampled %d" % nsamp
    # exact nu_m via class counts
    q, r = divmod(m, b - 1)
    cls = [q + (1 if 1 <= c <= r else 0) for c in range(b - 1)]  # n = 1..m, residue c
    cubecls = [0] * (b - 1)
    for c in range(b - 1):
        cubecls[c ** 3 % (b - 1)] += cls[c]
    U = Ufloat(w, b)
    tv = 0.0
    floor = 0.0
    tv_noR = 0.0
    for s in range(len(cnt)):
        model = (b - 1) * cubecls[s % (b - 1)] / m * U[s]
        tv += abs(cnt[s] / N - model)
        tv_noR += abs(cnt[s] / N - U[s])
        if mode != "exact":
            floor += math.sqrt(2 * model / (math.pi * N))
    tv /= 2
    tv_noR /= 2
    floor /= 2
    fr = (lo_m - 1) / m   # share of n <= m whose cube has fewer than w digits
    print("  b=%3d w=%3d m=%d (m^3/b^(w-1)=%.3f, share padded=%.3f) %-15s TV=%.4f  sqrt(w)TV=%.3f  "
          "[floor %.4f; TV vs U_w alone %.3f]" % (b, w, m, m ** 3 / b ** (w - 1), fr, mode, tv, math.sqrt(w) * tv,
                                                   floor, tv_noR))
    return tv


res = {}
for b, ws in ((7, (6, 9, 12, 15, 18, 21)), (8, (6, 9, 12, 15, 18, 21))):
    for ratio in (1.2, 1.8):   # m^3/b^(w-1) ~ ratio^3, strictly inside the length class (b^(1/3) > 1.9)
        tvs = [tv_case(b, w, ratio, None, 0) for w in ws]
        res[(b, ratio)] = tvs
for ratio in (1.2, 1.8):
    tvs = [tv_case(67, 9, ratio, None, 0)]
    for w, ns in ((30, 400000), (60, 400000), (120, 400000)):
        tvs.append(tv_case(67, w, ratio, ns, 100 + w))
    res[(67, ratio)] = tvs
for k, v in res.items():
    dec = all(v[i + 1] < v[i] for i in range(len(v) - 1))
    print("  b=%d ratio=%.1f: TV decreasing in w: %s" % (k[0], k[1], dec))

print("\nelapsed %.1f s; %s" % (time.time() - T0, "ALL OK" if not FAIL else "FAILURES: %d" % len(FAIL)))
sys.exit(1 if FAIL else 0)
