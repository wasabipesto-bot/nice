"""Audit of digitsum-low: exponents, thresholds, D rows, non-vacuity instances.

Independent recomputation from the Lean definitions (read from the .lean files, not from the
blueprint). Standard library only. Run: nice -n 19 python3 -I numbers.py
"""
from decimal import Decimal as Dc, getcontext, ROUND_CEILING
import math

getcontext().prec = 80


def cdiv(a, b):  # Nat ceilDiv  ⌈/⌉
    return -(-a // b)


def tsub(a, b):  # Nat truncated subtraction
    return max(0, a - b)


def clog(b, n):  # Nat.clog b n: least k with n <= b^k (b >= 2)
    k, p = 0, 1
    while p < n:
        p *= b
        k += 1
    return k


def nlog(b, n):  # Nat.log b n: greatest k with b^k <= n (n >= 1)
    k, p = 0, b
    while p <= n:
        p *= b
        k += 1
    return k


# --- WeylTop.expo (written exponents), verbatim from WeylTop/Expo.lean
def expo(d):
    if d <= 1:
        return (0, 0, 0, 1)
    a, e, c, f = expo(d - 1)
    D = d
    eD = 4 * e + 2
    aD = 2 * a + 6 * e + 5 + clog(2, D)
    fD = max(max(2 * f + 4 * e + 4, tsub(D * (4 * e + 4), eD)),
             tsub(cdiv(D * (2 * f + 2 * e + 2), D - 1), eD))
    cD = max(max(2 * a + 6 * e + 3 * f + c + 11, tsub(D * (2 * a + 6 * e + 11), aD)),
             tsub(cdiv(D * (a + 3 * e + c + 3 * f + 6), D - 1), aD))
    return (aD, eD, cD, fD)


# --- WeylLow.lowExpo, verbatim from WeylLow/Expo2.lean
def lowExpo(d):
    if d <= 1:
        return (0, 0, 0, 1)
    if d == 2:
        return (3, 2, 13, 4)
    a, e, c, f = lowExpo(d - 1)
    D = d
    eD = 4 * e + 2
    aD = 2 * a + 6 * e + 5 + clog(2, D)
    fD = max(max(2 * f + 2 * e + 2, tsub(D * (2 * e + 2), eD)),
             tsub(cdiv(D * (2 * f + 2 * e + 2), D - 1), eD))
    cD = max(max(a + 3 * e + 3 * f + c + 5, tsub(D * (a + 3 * e + 4), aD)),
             tsub(cdiv(D * (a + 3 * e + c + 3 * f + 6), D - 1), aD))
    return (aD, eD, cD, fD)


print("== exponents ==")
print("d | written (a,e,c,f) gE 2a+c+4 | low (a',e',c',f') gL=2e'+f' gD=e'+f' 2a'+c'+4 | low <= written componentwise")
for d in range(1, 9):
    W = expo(d); L = lowExpo(d)
    gE = 2 * W[1] + W[3]
    gL = 2 * L[1] + L[3]
    gD = L[1] + L[3]
    le = all(x <= y for x, y in zip(L, W))
    print(d, W, gE, 2 * W[0] + W[2] + 4, "|", L, gL, gD, 2 * L[0] + L[2] + 4, "|", le)
assert lowExpo(2) == (3, 2, 13, 4) and lowExpo(3) == (25, 10, 39, 14) and lowExpo(4) == (117, 42, 141, 50)
for d in range(2, 9):
    a, e, c, f = lowExpo(d)
    assert 5 <= 2 * e + f and d <= f and e <= f and a <= c + 1 and 6 <= e + f, d


# --- thresholds: hK is (ln b + 4)^(k g) <= b^(k-1), i.e. (k-1) x >= k g ln(x+4), x = ln b
def phi(x, k, g):
    return (k - 1) * x - k * g * (x + 4).ln()


def xstar(k, g):
    """least x >= 0 with phi >= 0 (phi decreases then increases; phi(0) < 0). k = None: limit."""
    if k is None:
        f = lambda x: x - g * (x + 4).ln()
        lo = Dc(g) - 4
    else:
        f = lambda x: phi(x, k, g)
        lo = Dc(k * g) / (k - 1) - 4
    if lo < 0:
        lo = Dc(0)
    assert f(lo) < 0
    hi = lo + 1
    while f(hi) < 0:
        hi *= 2
    for _ in range(int(getcontext().prec * 3.33) + 20):
        mid = (lo + hi) / 2
        if f(mid) >= 0:
            hi = mid
        else:
            lo = mid
    return hi


def up2(x):
    return x.quantize(Dc("0.01"), rounding=ROUND_CEILING)


def holds_hK(b, k, g, prec):
    getcontext().prec = prec
    x = Dc(b).ln()
    r = phi(x, k, g) >= 0
    getcontext().prec = 80
    return r


def least_b(k, g):
    """least natural b satisfying hK exactly (high precision)."""
    xs = xstar(k, g)
    digits = int(xs / Dc(10).ln()) + 30
    getcontext().prec = digits + 20
    xs = xstar(k, g)  # again, at the high precision
    b0 = int(xs.exp())  # floor(e^x*) (x* computed at 80 digits; b0 within a few units)
    getcontext().prec = 80
    lo = b0 - 5
    assert not holds_hK(lo, k, g, digits + 40)
    b = lo
    while not holds_hK(b, k, g, digits + 40):
        b += 1
    return b, digits + 40


stages = {
    "S1 (low_C_written, gE)": [2 * expo(d)[1] + expo(d)[3] for d in (2, 3, 4)],
    "S2 (low_C, gL)": [2 * lowExpo(d)[1] + lowExpo(d)[3] for d in (2, 3, 4)],
    "S3 (low_C_dy, gD)": [lowExpo(d)[1] + lowExpo(d)[3] for d in (2, 3, 4)],
}
claimed = {
    "S1 (low_C_written, gE)": ["54.19", "362.04", "2243.21"],
    "S2 (low_C, gL)": ["40.49", "251.25", "1278.67"],
    "S3 (low_C_dy, gD)": ["27.64", "163.96", "824.24"],
}
sep = {  # the separate hypothesis on b (hb2 / hb3) as ln of its least b
    "S1 (low_C_written, gE)": [Dc(2 * expo(d)[0] + expo(d)[2] + 4) * Dc(2).ln() for d in (2, 3, 4)],
    "S2 (low_C, gL)": [Dc(2 * lowExpo(d)[0] + lowExpo(d)[2] + 4) * Dc(2).ln() for d in (2, 3, 4)],
    "S3 (low_C_dy, gD)": [Dc(5).ln() + Dc(2 * lowExpo(d)[0] + lowExpo(d)[2] + 4) * Dc(2).ln()
                          for d in (2, 3, 4)],
}

print("\n== thresholds: least ln b with the Lean hypothesis hK (rounded up to 0.01) ==")
least_pow2 = {}
for st, gs in stages.items():
    for i, (d, g) in enumerate(zip((2, 3, 4), gs)):
        row = []
        for k in (2, 3, 4, 8, 16, 100, 1000):
            row.append((k, str(up2(xstar(k, g)))))
        lim = xstar(None, g)
        b, pr = least_b(4, g)
        getcontext().prec = pr
        lnb = Dc(b).ln()
        lnbm = Dc(b - 1).ln()
        getcontext().prec = 80
        # least power of two
        n = max(1, int(xstar(4, g) / Dc(2).ln()) - 2)
        assert not holds_hK(2 ** n, 4, g, 80)
        while not holds_hK(2 ** n, 4, g, 80):
            n += 1
        least_pow2[(st, d)] = n
        x4 = xstar(4, g)
        print(f"{st} d={d} g={g}: k=4: x*={x4:.6f} -> {up2(x4)} (claimed {claimed[st][i]});"
              f" least integer b at k=4 has ln b = {lnb:.6f} (b-1: {lnbm:.6f}; {len(str(b))} digits);"
              f" least 2^n at k=4: n={n}")
        print(f"    by k: {row}; k->inf limit {lim:.4f} (not attained);"
              f" separate hyp. on b needs ln b >= {sep[st][i]:.4f}: implied by hK for every k>=2: {sep[st][i] < lim}")
        # x*(k) strictly decreasing in k on 2..400
        vals = [xstar(k, g) for k in range(2, 60)]
        assert all(vals[j] > vals[j + 1] for j in range(len(vals) - 1))


# --- lowParams / lowParamsD verbatim (lam passed as a Decimal)
def ceil_nat(x):  # ⌈x⌉₊
    return max(0, int(x.to_integral_value(rounding=ROUND_CEILING)))


def lowParams(e, f, k, b, ap, k0, A, lam):
    L = nlog(2, b)
    k2 = (k + 1) // L + 1
    m = ap + k0 + 2 * A + 3 + k2
    K1 = e * k * m + ap + 1
    K2 = f * k * m + k0 + 1
    Y = tsub(k, 1) * m + ap + k0 + 2 * A + 4
    D = ceil_nat(lam * K1) + 2 * K1 + K2 + A + Y + 2
    W = 2 * D + 17 * (K1 + 2) * Y * (L + 1)
    return dict(k2=k2, m=m, K1=K1, K2=K2, Y=Y, D=D, W=W)


def lowParamsD(e, f, k, b, ap, k0, A, lam):
    L = nlog(2, b)
    k2 = (k + 1) // L + 1
    m = 2 * (ap + k0 + 2 * A + 2 * k2 + 7)
    K1 = e * k * m + ap + 1
    K2 = f * k * m + k0 + 1
    Y = 2 * tsub(k, 1) * m + ap + k0 + 2 * A + 4
    D = ceil_nat(lam * K1) + 2 * K1 + K2 + A + Y + 2
    W = 2 * D + 17 * (K1 + 2) * Y * (L + 1)
    return dict(k2=k2, m=m, K1=K1, K2=K2, Y=Y, D=D, W=W)


def lam(b):
    # lam b = max_{p | b} ln b / (v_p(b) ln p)
    n, p, fac = b, 2, {}
    while p * p <= n:
        while n % p == 0:
            fac[p] = fac.get(p, 0) + 1
            n //= p
        p += 1
    if n > 1:
        fac[n] = fac.get(n, 0) + 1
    return fac


def lam_val(base, expo_):
    # b = base^expo_ ; factor base only
    fac = lam(base)
    lnb = Dc(base).ln() * expo_
    return max(lnb / (Dc(v * expo_) * Dc(p).ln()) for p, v in fac.items())


print("\n== D rows (a'=0, kappa0=1, A=1, b = least power of 2 allowed at k=4, lam = 1) ==")
for d in (2, 3, 4):
    ws = expo(d)
    lo = lowExpo(d)
    for st, fn, e, f in (("S1", lowParams, ws[1], ws[3]), ("S2", lowParams, lo[1], lo[3]),
                         ("S3", lowParamsD, lo[1], lo[3])):
        key = [s for s in stages if s.startswith(st)][0]
        n = least_pow2[(key, d)]
        p = fn(e, f, 4, 2 ** n, 0, 1, 1, Dc(1))
        print(f"{st} d={d} b=2^{n} L={n}: {p}; 10^6 D^2 = {10**6 * p['D']**2:.4e}")
# k = 16 and A = 2 spot values
print("S2 d=2,3,4 k=16 b=2^64:", [lowParams(lowExpo(d)[1], lowExpo(d)[3], 16, 2 ** 64, 0, 1, 1, Dc(1))['D'] for d in (2, 3, 4)])

# a row by hand, printed for the report: S2, d = 2, k = 4, b = 2^59
print("\nhand row S2 d=2 k=4 b=2^59:", lowParams(2, 4, 4, 2 ** 59, 0, 1, 1, Dc(1)))
print("hand row S3 d=2 k=4 b=2^40:", lowParamsD(2, 4, 4, 2 ** 40, 0, 1, 1, Dc(1)))
# small-L drift check: k2 with natural division
print("k2 at k=4 for L = 3,4,5,6,59:", [((4 + 1) // L + 1) for L in (3, 4, 5, 6, 59)])


# --- non-vacuity: P = X^d, m = b^j, w = d j + 1, a' = 0, s = floor(c_w), C chosen
print("\n== non-vacuity instances (P = X^d, height 1, m = b^j, w = dj+1, a'=0, m1=0) ==")


def instance(st, d, base, ex, k=4):
    b = base ** ex
    key = [s for s in stages if s.startswith(st)][0]
    g = stages[key][(2, 3, 4).index(d)]
    okK = holds_hK(b, k, g, 80)
    if st == "S3":
        a, e, c, f = lowExpo(d)
        ok2 = 5 * 2 ** (2 * a + c + 4) <= b
        fn = lowParamsD
    elif st == "S2":
        a, e, c, f = lowExpo(d)
        ok2 = 2 ** (2 * a + c + 4) <= b
        fn = lowParams
    else:
        a, e, c, f = expo(d)
        ok2 = 2 ** (2 * a + c + 4) <= b
        fn = lowParams
    lm = lam_val(base, ex)
    # choose w = d j + 1 with w >= max(W, (1000 (C+1) D)^2) at C = C0, and A = max(1, clog_b w)
    C0 = Dc("0.07")
    j = 1
    while True:
        w = d * j + 1
        A = max(1, clog(b, w))
        p = fn(e, f, k, b, 0, 1, A, lm)
        D = p['D']
        lamv = (C0 + 1) * D / Dc(w).sqrt()
        if p['W'] <= w and lamv <= Dc(1) / 1000:
            break
        j = max(j + 1, int(j * 1.01))
    # remaining hypotheses
    # m = b^j is not materialised: the digits of m^d = b^(dj) number dj+1
    hm = (d * 1) ** 2 <= 4  # m >= 4 trivially (b >= 2, j >= 1)
    hC = C0 <= Dc("0.33") * Dc(w).ln().sqrt()
    err = 25 * (C0 + 1) * D / Dc(w).sqrt() + Dc("0.45") * (Dc(w) ** (Dc(-1) / 3))
    width = 2 * C0 * b * Dc(w).sqrt()
    print(f"{st} d={d} b={base}^{ex} (ln b={Dc(b).ln():.3f}, lam={lm:.4f}): hK(k={k}) {okK}, sep {ok2};"
          f" w={w} (A={A}, D={D}, W={p['W']}), hlam {lamv:.3e}<=1e-3, hC {hC}, theta bound {err:.4f},"
          f" window width 2Cb sqrt(w) >= b-1: {width >= b - 1}")
    return okK and ok2 and hC and err < 1


ok = True
for st in ("S1", "S2", "S3"):
    for d in (2, 3, 4):
        key = [s for s in stages if s.startswith(st)][0]
        n = least_pow2[(key, d)]
        ok &= instance(st, d, 2, n)
        # a non-prime-power base: 6^j, least j with hK at k = 4
        g = stages[key][(2, 3, 4).index(d)]
        jj = max(1, int(xstar(4, g) / Dc(6).ln()) - 2)
        assert not holds_hK(6 ** jj, 4, g, 80)
        while not holds_hK(6 ** jj, 4, g, 80):
            jj += 1
        ok &= instance(st, d, 6, jj)
print("all instances satisfy every hypothesis with theta bound < 1:", ok)

print("\n== separate hypothesis vs the k -> inf limit of hK, d = 2..8 (is hb2/hb3 implied for every k?) ==")
for d in range(2, 9):
    a, e, c, f = expo(d); gw = 2 * e + f
    la, le_, lc, lf = lowExpo(d)
    r1 = Dc(2 * a + c + 4) * Dc(2).ln() < xstar(None, gw)
    r2 = Dc(2 * la + lc + 4) * Dc(2).ln() < xstar(None, 2 * le_ + lf)
    r3 = Dc(5).ln() + Dc(2 * la + lc + 4) * Dc(2).ln() < xstar(None, le_ + lf)
    print(d, "S1", r1, "S2", r2, "S3", r3,
          f"(S3: {Dc(5).ln() + Dc(2 * la + lc + 4) * Dc(2).ln():.2f} vs limit {xstar(None, le_ + lf):.2f})")
