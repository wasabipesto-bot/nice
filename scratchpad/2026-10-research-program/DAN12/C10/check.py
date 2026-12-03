#!/usr/bin/env python3
"""Numerical checks for DAN12/C10/PROOF.md (conjecture 10, local limit for the low-half digit count, b = 2^k).

Run:  nice -n 19 python3 -I check.py > check_out.txt
Every section asserts its inequality; any failure raises AssertionError and exits non-zero.
Section numbers refer to PROOF.md.  Pure Python (no numpy)."""
import cmath, math, random, sys
from fractions import Fraction
from math import gcd, log, pi, sqrt

TAU = 2 * pi
def e(x): return cmath.exp(1j * TAU * x)
def nrm(x):  # distance to nearest integer (float or Fraction)
    f = x - math.floor(x)
    return min(f, 1 - f)
def ilen(v, b):
    c = 0
    while v: v //= b; c += 1
    return c
def digits(v, b):
    out = []
    while v: v, r = divmod(v, b); out.append(r)
    return out
FAILS = 0
def check(cond, msg):
    global FAILS
    if not cond:
        FAILS += 1
        print("FAIL:", msg)
    assert cond, msg

rng = random.Random(20261203)
print("check.py for C10/PROOF.md")

# ---------------------------------------------------------------- §0 / Lemma 1.1: I_b, A_b, Lean conventions
print("\n§0/§1  I_b and A_b against the Lean definitions")
def iroot_ceil(x, r):  # least n >= 0 with n^r >= x
    lo, hi = 1 << max(0, x.bit_length() // r - 1), 1 << (x.bit_length() // r + 1)
    assert lo ** r < x <= hi ** r
    while lo < hi:
        mid = (lo + hi) // 2
        if mid ** r >= x: hi = mid
        else: lo = mid + 1
    return lo
def Ib_bounds(b):
    L = (b + 3) // 5; t = b - (5 * L - 3)
    assert 0 <= t <= 3
    # beta_j = b^(L - 1 + j/6 * {0,2,3,4,6}[...]): beta0=b^(L-1), beta1=b^(L-2/3), beta2=b^(L-1/2), beta3=b^(L-1/3), beta4=b^L
    six = [6 * L - 6, 6 * L - 4, 6 * L - 3, 6 * L - 2, 6 * L]
    N1 = iroot_ceil(b ** six[t], 6); N2 = iroot_ceil(b ** six[t + 1], 6)
    return L, t, N1, N2
# brute force for b = 8 (k = 3) and the excluded b = 16 (k = 4)
for b in (8, 16):
    L = (b + 3) // 5; rb = (b - 2) // 5 + 1
    check(rb == L, "rootBound = L")
    I = [n for n in range(b ** rb) if ilen(n * n, b) + ilen(n ** 3, b) == b]
    if b % 5 == 1:
        check(I == [], "I_b empty when b = 1 mod 5"); print(f"  b={b}: I_b empty (4 | k), as Lemma 1.1 says")
    else:
        _, t, N1, N2 = Ib_bounds(b)
        check(I == list(range(N1, N2)), "I_b interval"); print(f"  b={b}: I_b = [{N1},{N2}) brute force, t={t}")
for k in (5, 6, 7, 9, 10, 11):
    b = 2 ** k; L, t, N1, N2 = Ib_bounds(b)
    f = lambda n: ilen(n * n, b) + ilen(n ** 3, b)
    check(f(N1) == b and f(N2 - 1) == b and f(N1 - 1) != b and f(N2) != b, "endpoints")
    # lengths constant on I_b: lengths at both ends agree
    check(ilen(N1 ** 2, b) == ilen((N2 - 1) ** 2, b) and ilen(N1 ** 3, b) == ilen((N2 - 1) ** 3, b), "w_e constant")
    check(b * (b - 1) // 2 % (b - 1) == 0, "b(b-1)/2 = 0 mod b-1")
    check(N2 - N1 >= (N2 - 1) // 2 and N1 >= b ** (L - 1), "length >= half, inside [b^(L-1), b^L)")
    check((b - 2) // 5 + 1 == L and N2 <= b ** L, "Lean range")
    print(f"  k={k}: t={t}, w2={ilen(N1**2,b)}, w3={ilen(N1**3,b)}, endpoints exact, |I_b| >= max(I_b)/2")
for k in (4, 8, 12, 16):
    b = 2 ** k; check(b % 5 == 1, "4|k iff b=1 mod 5")
for k in range(3, 40):
    check((k % 4 == 0) == ((2 ** k) % 5 == 1), "4|k iff b = 1 mod 5")
print("  4 | k  <=>  b = 1 (mod 5), k = 3..39")

# ---------------------------------------------------------------- §2: exact DFT product formula
print("\n§2  exact DFT of a digit-product function (Lemma 2.1)")
for b, w in ((4, 2), (4, 3), (8, 2), (8, 3), (6, 3)):
    for trial in range(3):
        fs = [[e(rng.random()) for _ in range(b)] for _ in range(w)]   # arbitrary f_i of modulus 1
        NN = b ** w
        F = []
        for N in range(NN):
            v = 1
            for i in range(w): v *= fs[i][(N // b ** i) % b]
            F.append(v)
        maxerr = 0
        for h in range(NN):
            direct = sum(F[N] * e(-h * N / NN) for N in range(NN)) / NN
            prod = 1
            for i in range(w):
                t = (h * b ** i % NN) / NN
                prod *= sum(fs[i][d] * e(-d * t) for d in range(b)) / b
            maxerr = max(maxerr, abs(direct - prod))
        check(maxerr < 1e-9, f"DFT product b={b} w={w}")
    print(f"  b={b} w={w}: |direct DFT - product formula| < 1e-9 (3 random product functions)")

# ---------------------------------------------------------------- §3: envelope g, G, rho, Lipschitz
print("\n§3  envelope g (Lemma 3.1), G <= 2 ln b + 4, rho (Lemma 3.2), Lipschitz (Lemma 3.3)")
def phi(t, b, th):
    s1 = sum(e(-d * t) for d in range(b // 2)); s2 = sum(e(-d * t) for d in range(b // 2, b))
    return (e(th) * s1 + s2) / b
def phi1(t, b):
    return sum(e(-d * t) for d in range(b)) / b
def gfun(a, b):
    m = min(a, b - 1 - a)
    return 1.0 if m == 0 else min(1.0, 1.0 / m)
for b in (8, 16, 32, 64):
    th = rng.random(); mu = (1 + e(th)) / 2
    worst = 0
    for trial in range(4000):
        t = rng.random()
        a = int(t * b)
        bound = gfun(a, b)
        worst = max(worst, abs(phi(t, b, th)) / bound, abs(mu * phi1(t, b)) / bound)
    check(worst <= 1 + 1e-12, f"envelope b={b}")
    G = sum(gfun(a, b) for a in range(b))
    check(G <= 2 * log(b) + 4, "G bound")
    print(f"  b={b}: max |phi|/g = {worst:.4f} <= 1;  G = {G:.3f} <= 2 ln b + 4 = {2*log(b)+4:.3f}")
for k in range(6, 15):
    b = 2 ** k
    # psi_b(t) = (2/b)|sin(pi b t/2)|/sin(pi t) on 1/(3b) <= t <= 1/2; fine grid near the left end, coarse after
    mx = 0
    n1 = 20000
    for j in range(n1 + 1):
        t = 1 / (3 * b) + j * (4 / b - 1 / (3 * b)) / n1
        mx = max(mx, (2 / b) * abs(math.sin(pi * b * t / 2)) / math.sin(pi * t))
    for j in range(20001):
        t = 4 / b + j * (0.5 - 4 / b) / 20000
        mx = max(mx, (2 / b) * abs(math.sin(pi * b * t / 2)) / math.sin(pi * t))
    check(mx <= 0.96, f"rho b={b}")
    if k in (6, 10, 14): print(f"  b=2^{k}: sup psi_b on ||t|| >= 1/(3b) = {mx:.5f} <= rho = 0.96 (limit 3/pi = {3/pi:.5f})")
for b in (64, 128):
    th = rng.random(); mu = (1 + e(th)) / 2
    worst = 0
    for trial in range(3000):
        t = 1 / (3 * b) + rng.random() * (1 - 2 / (3 * b))
        psi = (2 / b) * abs(math.sin(pi * b * t / 2)) / abs(math.sin(pi * t))
        worst = max(worst, abs(phi(t, b, th)) - psi, abs(mu * phi1(t, b)) - psi)
    check(worst <= 1e-12, "|phi|, |mu phi1| <= psi")
    worstL = 0
    for trial in range(3000):
        t = (rng.random() - 0.5) * 4 / b
        worstL = max(worstL, abs(phi(t, b, th) - mu) / (pi * b * abs(t)), abs(mu * phi1(t, b) - mu) / (pi * b * abs(t)))
    check(worstL <= 1, "Lipschitz")
    print(f"  b={b}: |phi|,|mu phi1| <= psi_b (max excess {worst:.1e}); |phi(t)-mu|/(pi b|t|) max {worstL:.3f} <= 1")

# ---------------------------------------------------------------- §4: Lemma 4.1 (Vinogradov-type), W2, W3 pieces
print("\n§4  Lemma 4.1 (Vinogradov-type lemma), vdC, W2 main case, W3 identities")
tested = 0
for trial in range(1200):
    H = rng.choice([2000, 5000, 20000])
    q0 = rng.randint(1, 12); a0 = rng.randint(0, q0 - 1)
    beta = a0 / q0 + rng.choice([0, 1, -1]) * rng.random() * 10 / H ** 2 * rng.choice([1, 10, 100])
    eps = rng.choice([0.002, 0.005, 0.01, 0.02])
    Gc = sum(1 for h in range(1, H + 1) if nrm(h * beta) <= eps)
    eta = Gc / H
    if eta <= 0 or eps > eta / 16 or H < 64 / eta ** 2: continue
    tested += 1
    ok = any(nrm(q * beta) <= 8 * q * eps / (eta * H) + 1e-15 for q in range(1, int(8 / eta) + 1))
    check(ok, f"Lemma 4.1 beta={beta} H={H} eps={eps}")
print(f"  Lemma 4.1: {tested} random instances satisfying the hypotheses; conclusion held in all")
check(tested >= 100, "enough Lemma 4.1 instances")

def wsum(coeffs, M):
    s = 0
    for m in range(M):
        x = 0.0
        for j, c in enumerate(coeffs): x += c * m ** j
        s += e(x % 1.0)
    return s
# van der Corput inequality (Lemma 4.2)
for trial in range(30):
    M = rng.randint(5, 120); co = [rng.random() for _ in range(4)]
    P = lambda m: sum(c * m ** j for j, c in enumerate(co))
    S = sum(e(P(m) % 1) for m in range(M))
    rhs = M + 2 * sum(abs(sum(e((P(m + h) - P(m)) % 1) for m in range(M - h))) for h in range(1, M))
    check(abs(S) ** 2 <= rhs + 1e-6, "vdC")
print("  Lemma 4.2 (van der Corput): 30 random cubic sums, inequality holds")
# W2 main case: if |S| >= delta M with M >= 1025 delta^-4, some q <= 64 delta^-2 has ||q g2|| <= 8192 delta^-6 M^-2 and
# ||q g1|| <= 26000 delta^-7 M^-1   (the intermediate constants of the proof, much sharper than 2^23 delta^-8)
cnt = 0
for trial in range(40):
    M = 20000
    q0 = rng.randint(1, 4); a0 = rng.randint(0, q0 - 1)
    g2 = a0 / q0 + (rng.random() - 0.5) * 2e-9
    g1 = rng.randint(0, 3) / 4 + (rng.random() - 0.5) * 1e-4
    S = 0
    for m in range(M): S += e((g2 * m * m + g1 * m) % 1.0)
    dl = abs(S) / M
    if dl == 0 or M < 1025 * dl ** -4: continue
    cnt += 1
    ok = any(nrm(q * g2) <= 8192 * dl ** -6 / M ** 2 and nrm(q * g1) <= 26000 * dl ** -7 / M for q in range(1, int(64 / dl ** 2) + 1))
    check(ok, "W2 main case")
print(f"  W2 main case: {cnt} sums with M = 20000 and M >= 1025 delta^-4; conclusion (sharp intermediate constants) held")
# W3 reduction identity: gamma3 m^3 - gamma3 v^3 = nu (m^3 - v^3)/q' (mod 1) when q' gamma3 = a + nu, m = q'u + v (exact)
for trial in range(2000):
    qq = rng.randint(1, 50); a = rng.randint(-100, 100); nu = Fraction(rng.randint(-10**6, 10**6), 10**9)
    g3 = (a + nu) / qq; v = rng.randint(0, qq - 1); u = rng.randint(0, 1000); m = qq * u + v
    lhs = g3 * (m ** 3 - v ** 3); rhs = nu * (m ** 3 - v ** 3) / qq
    check((lhs - rhs).denominator == 1, "cubic class identity")
    g2 = Fraction(rng.randint(-10**6, 10**6), rng.randint(1, 10**6)); qv = qq * g2 - a
    lhs2 = g2 * (m * m - v * v); rhs2 = qv * (m * m - v * v) / qq
    check((lhs2 - rhs2).denominator == 1, "quadratic class identity")
print("  §4.3/§4.4 class identities (exact rationals, 2000 cases each): hold")
# Abel summation bound used in W2/W3
for trial in range(300):
    n = rng.randint(1, 60); x = [e(rng.random()) for _ in range(n)]; y = [e(rng.random() * 0.05 * i) for i in range(n)]
    lhs = abs(sum(x[i] * y[i] for i in range(n)))
    pm = max(abs(sum(x[:U])) for U in range(1, n + 1))
    var = sum(abs(y[i + 1] - y[i]) for i in range(n - 1))
    check(lhs <= pm * (1 + var) + 1e-9, "Abel")
print("  Abel summation bound: 300 random cases hold")

# ---------------------------------------------------------------- §5: arc-mass lemma by brute force
print("\n§5  arc-mass lemma (Lemma 5.1), brute force")
def arcset(b, w, Q, V):
    NN = b ** w; S = set()
    for q in range(1, Q + 1):
        for a in range(q):
            if gcd(a, q) != 1: continue
            c = Fraction(a * NN, q)
            lo = math.ceil(c - V); hi = math.floor(c + V)
            for h in range(lo, hi + 1): S.add(h % NN)
    return S
def Gamma(h, b, w, weight):
    v = 1.0
    for j in range(1, w + 1):
        aj = (h // b ** (w - j)) % b
        v *= weight(j, aj)
    return v
for (b, w, Q, V) in ((8, 5, 2, 1), (8, 5, 3, 2), (8, 6, 2, 3), (8, 6, 3, 1), (8, 6, 4, 0.5), (4, 8, 3, 2), (16, 4, 2, 2), (8, 4, 5, 3), (4, 10, 6, 5), (4, 9, 8, 7), (2, 14, 5, 3)):
    S = arcset(b, w, Q, V)
    p = math.ceil(log(2 * Q * Q) / log(b) - 1e-12); s = math.ceil(log(2 * V + 1) / log(b) - 1e-12)
    G = sum(gfun(a, b) for a in range(b))
    tot = sum(Gamma(h, b, w, lambda j, aj: gfun(aj, b)) for h in S)
    bound = 4 * G ** (p + s) if p + s <= w else G ** w
    check(tot <= bound, "arc mass")
    # structural claim: per prefix of p digits, at most 4 strings of the first w-s digits
    if p + s <= w:
        per = {}
        for h in S:
            pre = h // b ** (w - p); mid = h // b ** s
            per.setdefault(pre, set()).add(mid)
        mx = max(len(v) for v in per.values())
        check(mx <= 4, "<= 4 strings per prefix")
    else:
        mx = None
    print(f"  b={b} w={w} Q={Q} V={V}: |arcs|={len(S)}, sum Gamma = {tot:.2f} <= bound {bound:.1f} (p={p}, s={s}, max strings/prefix={mx})")

# ---------------------------------------------------------------- §6: non-dyadic chain lemma
print("\n§6  chain lemma (Lemma 6.2): non-dyadic r, den <= b^K1  =>  every K1+1 consecutive i >= K1 has ||b^i r|| >= 1/(2b)")
for b, K1 in ((4, 1), (4, 2), (8, 1), (8, 2), (16, 1), (16, 2), (64, 1)):
    Qm = b ** K1; n_r = 0
    qs = range(3, Qm + 1) if Qm <= 300 else rng.sample(range(3, Qm + 1), 300)
    for q in qs:
        if q & (q - 1) == 0: continue
        for a in (range(1, q) if q < 60 else rng.sample(range(1, q), 40)):
            if gcd(a, q) != 1: continue
            r = Fraction(a, q); n_r += 1
            vals = [nrm(b ** i * r) for i in range(K1, K1 + 6 * (K1 + 1))]
            for st in range(len(vals) - K1):
                check(max(vals[st:st + K1 + 1]) >= Fraction(1, 2 * b), f"chain b={b} r={r}")
    print(f"  b={b} K1={K1}: {n_r} non-dyadic rationals, every window of K1+1 consecutive indices has a far point")

# ---------------------------------------------------------------- §7: telescoping, Wallis, binomial
print("\n§7.2/§8  telescoping (§7.2), Wallis lower bound (Lemma 8.1), binomial shift (Lemma 8.2)")
for trial in range(500):
    n = rng.randint(1, 30)
    xs = [cmath.rect(rng.random(), TAU * rng.random()) for _ in range(n)]
    ys = [cmath.rect(rng.random(), TAU * rng.random()) for _ in range(n)]
    px = 1; py = 1
    for v in xs: px *= v
    for v in ys: py *= v
    check(abs(px - py) <= sum(abs(xs[i] - ys[i]) for i in range(n)) + 1e-12, "telescoping")
worst = 10
for m in range(1, 20001):
    cm = math.exp(math.lgamma(2 * m + 1) - 2 * math.lgamma(m + 1) - 2 * m * log(2))
    worst = min(worst, cm * math.sqrt(pi * (m + 0.5)))
check(worst >= 1 - 1e-12, "Wallis")
print(f"  C(2m,m)/4^m * sqrt(pi(m+1/2)) >= {worst:.6f} >= 1 for m = 1..20000")
ncase = 0
for Mp in range(2, 3001, 2):
    c0 = math.comb(Mp, Mp // 2)
    for x in range(0, 13):
        if 4 * x > Mp: continue          # hypothesis 2x <= m = M'/2
        ncase += 1
        check(math.comb(Mp, Mp // 2 + x) * Mp >= c0 * (Mp - 4 * x * x), "binomial ratio")
print(f"  C(M',M'/2+x) >= C(M',M'/2)(1 - 4x^2/M') in exact integers: {ncase} cases (M' even <= 3000, 0 <= x <= 12, 2x <= M'/2)")

# ---------------------------------------------------------------- §8: inverse-theorem transfer: class lengths
print("\n§6  transfer to A_b (Lemma 6.1): b^w2/M_r^2 <= 16 b^3, b^w3/M_r^3 <= 64 b^4, n_1 <= 4 b M_r")
for k in (6, 7, 9, 10, 11):
    b = 2 ** k; L, t, N1, N2 = Ib_bounds(b)
    w2 = ilen(N1 ** 2, b); w3 = ilen(N1 ** 3, b)
    Mr_min = (N2 - N1) // (b - 1)           # every class has at least floor(|I|/(b-1)) members
    check(b ** w2 <= 16 * b ** 3 * Mr_min ** 2, "w2 transfer")
    check(b ** w3 <= 64 * b ** 4 * Mr_min ** 3, "w3 transfer")
    check(N2 <= 4 * b * Mr_min, "n1 <= 4 b M_r")
    check(Mr_min >= 1, "classes nonempty")
print("  k = 6, 7, 9, 10, 11: all three hold (exact integers)")

# ---------------------------------------------------------------- §9: the constants and B
print("\n§9  explicit constants (§9 of PROOF.md) and the least admissible k")
D = 705; K1 = 238; K2 = 701; P_S_BIG = 477 + 702
def conds(k, c=0.79):
    lb = k * log(2); b = 2.0 ** k if k < 1000 else None
    G = 2 * lb + 4; lnG = log(G)
    out = {}
    out['k>=720'] = k >= 720
    out['kappa<=1/3'] = 776 * lnG / lb <= 1 / 3
    # w_min = 2L - 1 >= (2b - 7)/5 ; need 2D + P_S_BIG <= w_min  (b >= 2^720: trivial)
    # N_rho = floor((w_min - 2D)/(K1+1)) >= (2b/5 - 2 - 2D)/(K1+1) - 1 ; log(b) huge -> use log-domain
    # ln E_small = ln 174 + 28 lnG - 2 lb ; ln E_big_dy = ln(32*2pi) + 2358 lnG - 3 lb ; rho term:
    lnNrho = lb + log(2 / 5) - log(K1 + 1)            # N_rho ~ (2b/5)/(K1+1) up to an additive constant (b >= 2^720)
    lnEbig_rho = log(64) + 2358 * lnG + math.exp(lnNrho) * log(0.96) * 0.99 if lnNrho < 700 else -1e300
    lnEs = log(174) + 28 * lnG - 2 * lb
    lnEd = log(64 * pi) + 2358 * lnG - 3 * lb
    m = max(lnEs, lnEd, lnEbig_rho)
    lnErr = m + log(math.exp(lnEs - m) + math.exp(lnEd - m) + math.exp(lnEbig_rho - m))
    # main term sqrt(2/(pi(b+1)))*(1 - 16 D^2/(b - 4D)) >= sqrt(2/pi) b^{-1/2} * (1 - 1/b) * (1 - 1e-200)  for b >= 2^720
    lnMain = 0.5 * log(2 / pi) - 0.5 * lb + log(1 - 3e-12)
    lnTarget = log(c) - 0.5 * lb
    x = lnErr - lnTarget
    out['final'] = False if x > 50 else (math.exp(lnMain - lnTarget) - math.exp(x) >= 1)
    return out
kmin = None
for k in range(720, 400001):
    if k % 4 == 0: continue
    if all(conds(k).values()):
        if kmin is None: kmin = k
    else:
        kmin = None
check(kmin is not None, "some k works")
print(f"  with c = 0.79: every k in [{kmin}, 400000] with 4 ∤ k satisfies (B1)-(B3); least such k0 = {kmin}")
c0 = conds(kmin); print("  conditions at k0:", c0)
# beyond 400000: each condition is monotone in k (checked analytically in §9); spot-check a few huge k
for k in (10 ** 6 + 1, 10 ** 7 + 1, 10 ** 9 + 1):
    check(all(conds(k).values()), "huge k")
print("  spot checks k = 10^6+1, 10^7+1, 10^9+1: all hold")
# inverse-theorem bookkeeping at T = b^3:  Q_T = 2^240 b^3 T^78 <= b^238, V_T = 2^719 b^4 T^232 <= b^701 for k >= 720
k = 720
check(240 + 3 * k + 78 * 3 * k <= 238 * k and 719 + 4 * k + 232 * 3 * k <= 701 * k, "K1, K2")
check(math.ceil((1 + 2 * 238 * k) / k) <= 477 and math.ceil((1 + 701 * k + 1e-9) / k) <= 702, "p, s")
print("  at k >= 720: Q_{b^3} <= b^238 (K1), V_{b^3} <= b^701 (K2), p <= 477, s <= 702 <= D = 705")
# exponent bookkeeping of W3
d_ex = {'q_h': 4, 'q0': 4, 'q1': 6, "q'": 10, 'Pi': 29, 'q2': 58, 'Q': 78, 'E': 232}
check(4 + 6 == 10 and 2 * 29 == 58 and 58 + 2 * 10 == 78 and 8 * 29 == 232, "W3 exponents")
check(12 + 17 + 2 == 31 and 6 + 172 == 178 and 178 + 62 == 240 and 23 + 688 == 711 and 8 * 86 == 688, "W3 powers of 2")
print("  W3 exponent arithmetic: Q <= 2^240 delta^-78, E = 2^711 delta^-232 (recomputed)")

# ---------------------------------------------------------------- §10: sampling P(S = b/2) on A_b, and the D-edge model
print("\n§10  sampling: P(S = b/2) on A_b vs sqrt(2/(pi b)), and vs the model S_edge + Bin(b-4D, 1/2) (D = 2)")
def sample_Ab(b, N, rg):
    L, t, N1, N2 = Ib_bounds(b)
    R = [r for r in range(b - 1) if (r * r * (r + 1)) % (b - 1) == 0]
    # exact class sizes
    sizes = []
    for r in R:
        n1 = N1 + ((r - N1) % (b - 1))
        sizes.append(0 if n1 >= N2 else (N2 - 1 - n1) // (b - 1) + 1)
    tot = sum(sizes)
    out = []
    for _ in range(N):
        x = rg.randrange(tot); i = 0
        while x >= sizes[i]: x -= sizes[i]; i += 1
        n1 = N1 + ((R[i] - N1) % (b - 1))
        out.append(n1 + (b - 1) * x)
    return out, len(R), tot
def S_and_edge(n, b, k, D):
    half = b // 2; tot = 0; edge = 0
    for v in (n * n, n ** 3):
        w = ilen(v, b)
        ds = digits(v, b)
        lows = [1 if d < half else 0 for d in ds]
        tot += sum(lows); edge += sum(lows[:D]) + sum(lows[-D:])
    return tot, edge
for k, N in ((5, 60000), (6, 60000), (7, 60000), (9, 15000)):
    b = 2 ** k; D = 2
    ns, nR, sizeA = sample_Ab(b, N, rng)
    hit = 0; edges = {}
    for n in ns:
        n2, n3 = n * n, n ** 3
        assert (n2 + n3) % (b - 1) == 0
        s, ed = S_and_edge(n, b, k, D)
        hit += (s == b // 2); edges[ed] = edges.get(ed, 0) + 1
    P = hit / N; pred = sqrt(2 / (pi * b))
    Mp = b - 4 * D
    Pmod = sum(cnt / N * math.comb(Mp, b // 2 - j) / 2 ** Mp for j, cnt in edges.items() if 0 <= b // 2 - j <= Mp)
    se = sqrt(P * (1 - P) / N)
    print(f"  b={b}: |R|={nR}, P(S=b/2)={P:.4f}±{se:.4f}  model(D=2)={Pmod:.4f}  sqrt(2/(pi b))={pred:.4f}  ratio {P/pred:.3f}")
    check(0.85 <= P / pred <= 1.12, "sampled probability near prediction")
    check(abs(P - Pmod) <= 5 * se + 0.003, "sampled probability near D-edge model")

sys.stdout.flush()
print("\nall checks passed" if FAILS == 0 else f"{FAILS} FAILURES")
sys.exit(0 if FAILS == 0 else 1)
