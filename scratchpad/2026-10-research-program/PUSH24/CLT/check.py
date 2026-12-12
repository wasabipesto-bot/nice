#!/usr/bin/env python3
"""check.py for PUSH24/CLT/PROOF.md.  Standard library only.
Run: nice -n 19 timeout 300 python3 -I check.py   (exit 0 iff every check passes)
Sections are numbered as the lemmas in PROOF.md they test."""
import math, random, sys, itertools
from fractions import Fraction as Fr

FAILS = []
def ok(cond, msg):
    print(("PASS " if cond else "FAIL ") + msg)
    if not cond:
        FAILS.append(msg)

E = math.e

# ---------- combinatorial helpers ----------
def stirling2_table(n):
    S = [[0] * (n + 1) for _ in range(n + 1)]
    S[0][0] = 1
    for i in range(1, n + 1):
        for k in range(1, i + 1):
            S[i][k] = k * S[i - 1][k] + S[i - 1][k - 1]
    return S

def falling(x, k):
    r = 1
    for i in range(k):
        r *= (x - i)
    return r

def bell(n, S):
    return sum(S[n][k] for k in range(n + 1))

S = stirling2_table(210)

# ---------- §1 Lemma 1 (occupancy law and factorial moments) by brute force ----------
print("== §1 occupancy: exact law and factorial moments (brute force)")
for (b, g) in [(3, 4), (4, 4), (4, 6), (5, 5), (6, 5), (5, 7)]:
    cnt = [0] * (b + 1)
    for t in itertools.product(range(b), repeat=g):
        cnt[len(set(t))] += 1
    law_ok = all(cnt[m] == S[g][m] * falling(b, m) for m in range(b + 1))
    tot = b ** g
    fm_ok = True
    for k in range(b + 1):
        lhs = Fr(sum(cnt[m] * math.comb(b - m, k) for m in range(b + 1)), tot)  # E C(N,k), N = b - occ
        rhs = math.comb(b, k) * Fr(b - k, b) ** g
        fm_ok &= (lhs == rhs)
    ok(law_ok and fm_ok, f"b={b} g={g}: P(occ=m)=S(g,m)(b)_m/b^g and E C(N,k)=C(b,k)(1-k/b)^g for all k")

# ---------- §1 Lemma 2 (real zeros) ----------
print("== §1 Lemma 2: recurrence and real-rootedness (Sturm, exact)")
def pmul(a, c):  # poly * scalar
    return [x * c for x in a]
def padd(a, c):
    n = max(len(a), len(c)); return [(a[i] if i < len(a) else 0) + (c[i] if i < len(c) else 0) for i in range(n)]
def pderiv(a):
    return [i * a[i] for i in range(1, len(a))] or [0]
def ptrim(a):
    a = list(a)
    while len(a) > 1 and a[-1] == 0:
        a.pop()
    return a
def prem(a, c):
    a = [Fr(x) for x in ptrim(a)]; c = [Fr(x) for x in ptrim(c)]
    while len(a) >= len(c) and any(a):
        f = a[-1] / c[-1]; sh = len(a) - len(c)
        for i in range(len(c)):
            a[sh + i] -= f * c[i]
        a.pop()
        a = ptrim(a) if a else [Fr(0)]
    return ptrim(a) if a else [Fr(0)]
def sturm_count(p, lo_inf=True, hi=Fr(1, 10**9)):
    """number of distinct real roots of p in (-inf, hi]"""
    p = ptrim(p)
    seq = [p, pderiv(p)]
    while True:
        r = prem(seq[-2], seq[-1])
        if all(x == 0 for x in r):
            break
        seq.append([-x for x in r])
    def sign_changes(vals):
        vals = [v for v in vals if v != 0]
        return sum(1 for i in range(1, len(vals)) if (vals[i] > 0) != (vals[i - 1] > 0))
    def at_minus_inf(q):
        d = len(q) - 1; return q[-1] * (-1) ** d
    def ev(q, x):
        s = Fr(0)
        for co in reversed(q):
            s = s * x + co
        return s
    return sign_changes([at_minus_inf(q) for q in seq]) - sign_changes([ev(q, hi) for q in seq])

allreal = True; recur = True
for b in range(2, 11):
    A = [0, b]  # g = 1: A_1 = b x
    for g in range(1, 15):
        coeffs = [S[g][m] * falling(b, m) for m in range(g + 1)]
        recur &= (ptrim(A) == ptrim(coeffs))
        d = min(g, b)
        nroots = sturm_count([Fr(x) for x in A])
        allreal &= (nroots == d) and (len(ptrim(A)) - 1 == d)
        # A_{g+1} = x[(1-x)A' + bA]
        Ad = pderiv(A)
        inner = padd(padd(Ad, [0] + [-x for x in Ad]), pmul(A, b))
        A = ptrim([0] + inner)
ok(recur, "A_g(x)=sum_m S(g,m)(b)_m x^m satisfies A_{g+1}=x[(1-x)A_g'+b A_g], b<=10, g<=14")
ok(allreal, "A_g has exactly min(g,b) distinct real zeros in (-inf,0], b<=10, g<=14")

# ---------- §1 Lemma 3 (variance) ----------
print("== §1 Lemma 3: model mean/variance formulas and bounds")
def var_occ(b, t):
    """sigma_t^2 = b(x-y) - b^2 (x^2-y), stable form; x=(1-1/b)^t, y=(1-2/b)^t"""
    b = float(b); t = float(t)
    L1 = -math.log1p(-1.0 / b)
    x = math.exp(-t * L1)
    y = math.exp(t * math.log1p(-2.0 / b))
    x2my = x * x * (-math.expm1(t * math.log1p(-1.0 / (b - 1) ** 2)))
    return b * (x - y) - b * b * x2my
def dvar(b, t):
    b = float(b); t = float(t)
    L1 = -math.log1p(-1.0 / b)
    x = math.exp(-t * L1); y = math.exp(t * math.log1p(-2.0 / b))
    x2my = x * x * (-math.expm1(t * math.log1p(-1.0 / (b - 1) ** 2)))
    eps = math.log1p(1.0 / (b * (b - 2)))
    return 2 * L1 * (b * x * x + b * (b - 1) * x2my) - b * (b - 1) * eps * y - b * L1 * x
# exact formula vs brute force
for (b, g) in [(4, 4), (5, 5), (5, 7)]:
    cnt = [0] * (b + 1)
    for t in itertools.product(range(b), repeat=g):
        cnt[b - len(set(t))] += 1
    tot = b ** g
    m1 = Fr(sum(k * c for k, c in enumerate(cnt)), tot); m2 = Fr(sum(k * k * c for k, c in enumerate(cnt)), tot)
    v = m2 - m1 * m1
    vf = b * (b - 1) * Fr(b - 2, b) ** g + b * Fr(b - 1, b) ** g - b * b * Fr(b - 1, b) ** (2 * g)
    ok(v == vf and m1 == b * Fr(b - 1, b) ** g, f"b={b} g={g}: Var N = b(b-1)(1-2/b)^g + b(1-1/b)^g - b^2(1-1/b)^(2g)")
# stable form against exact rationals
mx = 0
for b in [50, 200, 1000]:
    for g in [b - 7, b]:
        vf = b * (b - 1) * Fr(b - 2, b) ** g + b * Fr(b - 1, b) ** g - b * b * Fr(b - 1, b) ** (2 * g)
        mx = max(mx, abs(float(vf) - var_occ(b, g)))
ok(mx < 1e-6, f"stable variance formula agrees with exact rationals (max err {mx:.2e})")
c0 = math.exp(-1) * (1 - 2 * math.exp(-1))
worst_dev = 0; worst_d = 0
for b in [1000, 10**4, 10**5, 10**6, 10**9, 2**60, 2**100, 2**200, 2**300]:
    worst_dev = max(worst_dev, abs(var_occ(b, b) - b * c0) if b < 2**60 else 0)
    for frac in [i / 200 for i in range(0, 201)]:   # the full range 0 <= t <= b of Lemma 3(b)
        t = b * frac
        worst_d = max(worst_d, abs(dvar(b, t)))
# |sigma_b^2 - b c0| <= 1 checked exactly where floats can resolve it
for b in [1000, 10**4, 10**5, 10**6, 10**7]:
    vf = b * (b - 1) * Fr(b - 2, b) ** b + b * Fr(b - 1, b) ** b - b * b * Fr(b - 1, b) ** (2 * b) if b <= 10**4 else None
    if vf is not None:
        worst_dev = max(worst_dev, abs(float(vf) - b * c0))
ok(worst_dev <= 1.0, f"|sigma_b^2 - b e^-1(1-2e^-1)| <= 1 (max {worst_dev:.4f}; limit value of the difference -> {var_occ(10**7,10**7)-10**7*c0:.4f})")
ok(worst_d <= 4.03, f"|d sigma_t^2/dt| <= 4.03 for t in [0, b] (max {worst_d:.4f})")
ok(abs(c0 - 0.09720) < 1e-4, f"e^-1(1-2e^-1) = {c0:.6f}")

# ---------- §1 Lemma 4 (model moment bound) ----------
print("== §1 Lemma 4: E Z^(2k) <= e sqrt(2k) (2k)^k in the model (exact)")
def model_central_moments(b, g, imax):
    """exact central moments of N (empty boxes), g balls b boxes, via factorial moments"""
    fm = [Fr(falling(b, k)) * Fr(b - k, b) ** g for k in range(imax + 1)]  # E (N)_k
    raw = [sum(S[r][k] * fm[k] for k in range(r + 1)) for r in range(imax + 1)]
    mu = raw[1]
    cen = [sum(math.comb(i, r) * raw[r] * (-mu) ** (i - r) for r in range(i + 1)) for i in range(imax + 1)]
    return mu, cen
lem4 = True; rows = []
for b in [30, 60, 100, 200]:
    mu, cen = model_central_moments(b, b, 12)
    var = cen[2]
    for k in range(1, 7):
        m2k = float(cen[2 * k] / var ** k)
        bound = E * math.sqrt(2 * k) * (2 * k) ** k
        lem4 &= (m2k <= bound)   # Lemma 4 assumes 2k <= e sigma^2; the bound is tested here for all k <= 6
    rows.append((b, float(var), float(cen[3] / var ** 1.5), float(cen[4] / var ** 2)))
ok(lem4, "E Z^(2k) <= e sqrt(2k)(2k)^k, b in {30,60,100,200}, k <= 6")
for r in rows:
    print(f"   model b={r[0]}: var={r[1]:.4f} skew={r[2]:+.4f} kurt={r[3]:.4f}")

# ---------- §1 Lemma 5 (model characteristic function) ----------
print("== §1 Lemma 5: |phi(u) - e^(-u^2/2)| <= 0.19|u|^3/sigma e^(-0.405u^2), |u| <= sigma/2")
def occ_law(b, g):
    tot = b ** g
    return [Fr(S[g][m] * falling(b, m), tot) for m in range(b + 1)]  # P(occ = m)
lem5 = True; worst = 0
for b in [20, 60, 120]:
    law = [float(p) for p in occ_law(b, b)]
    mu = sum(m * p for m, p in enumerate(law)); var = sum((m - mu) ** 2 * p for m, p in enumerate(law)); sd = math.sqrt(var)
    for i in range(1, 401):
        u = (sd / 2) * i / 400
        ph = sum(p * complex(math.cos(u * (m - mu) / sd), math.sin(u * (m - mu) / sd)) for m, p in enumerate(law))
        lhs = abs(ph - math.exp(-u * u / 2)); rhs = 0.19 * u ** 3 / sd * math.exp(-0.405 * u * u)
        worst = max(worst, lhs / rhs)
        lem5 &= lhs <= rhs + 1e-12
# random Poisson-binomial (the lemma is stated for any Bernoulli sum)
rng = random.Random(5)
for trial in range(30):
    n = rng.randint(5, 60); ps = [rng.random() for _ in range(n)]
    var = sum(p * (1 - p) for p in ps); sd = math.sqrt(var)
    for i in range(1, 101):
        u = (sd / 2) * i / 100
        ph = 1
        for p in ps:
            ph *= ((1 - p) * complex(math.cos(-u * p / sd), math.sin(-u * p / sd)) + p * complex(math.cos(u * (1 - p) / sd), math.sin(u * (1 - p) / sd)))
        lhs = abs(ph - math.exp(-u * u / 2)); rhs = 0.19 * u ** 3 / sd * math.exp(-0.405 * u * u)
        worst = max(worst, lhs / rhs); lem5 &= lhs <= rhs + 1e-12
ok(lem5, f"char. function bound on exact occupancy laws (b=20,60,120) and 30 random Bernoulli sums (max ratio {worst:.3f})")
I2 = math.sqrt(math.pi) / (2 * 0.405 ** 1.5)
ok(0.19 * I2 <= 0.66, f"0.19 * int u^2 e^(-0.405u^2) du = {0.19*I2:.4f} <= 0.66")
ok(24 / (math.pi * math.sqrt(2 * math.pi)) <= 3.048, f"24/(pi sqrt(2pi)) = {24/(math.pi*math.sqrt(2*math.pi)):.5f}")
# Kolmogorov distance of the model (information; BE with C0=0.56 must hold)
for b in [60, 120, 200]:
    law = [float(p) for p in occ_law(b, b)]
    mu = sum(m * p for m, p in enumerate(law)); sd = math.sqrt(sum((m - mu) ** 2 * p for m, p in enumerate(law)))
    cdf = 0; kd = 0
    for m, p in enumerate(law):
        z = (m - mu) / sd; Phi = 0.5 * math.erfc(-z / math.sqrt(2))
        kd = max(kd, abs(cdf - Phi)); cdf += p; kd = max(kd, abs(cdf - Phi))
    ok(kd <= 0.56 / sd, f"model b={b}: Kolmogorov distance {kd:.4f} <= 0.56/sigma = {0.56/sd:.4f}")

# ---------- §2 Lemma 6 (closed form of binom_moment's error) ----------
print("== §2 Lemma 6: binom_moment error <= 5 e^k C(b,k) b^-rho")
lem6 = True
for b in [10**3, 10**4, 2**40]:
    lb = math.log(b)
    for q in [1, 2, 5, 10]:
        for rho in [1, 2, 3, 5]:
            j = math.ceil(max(E * E * q, rho * lb))
            for g in [b - 50, b]:
                for k in range(0, q + 1):
                    # log of [2 b^-rho (1+k/b)^g + 3 C(g,j)(k/b)^j] vs log(5 e^k b^-rho)
                    t1 = math.log(2) - rho * lb + g * math.log1p(k / b)
                    if k == 0:
                        t2 = -math.inf if j > 0 else math.log(3)
                    else:
                        t2 = math.log(3) + (math.lgamma(g + 1) - math.lgamma(j + 1) - math.lgamma(g - j + 1)) + j * math.log(k / b)
                    m = max(t1, t2); tot = m + math.log(math.exp(t1 - m) + math.exp(t2 - m))
                    lem6 &= tot <= math.log(5) + k - rho * lb + 1e-12
ok(lem6, "Lemma 6 inequality on a grid (b up to 2^40, q <= 10, rho <= 5, k <= q)")

# ---------- §2 Lemma 7 (central moments from factorial moments) ----------
print("== §2 Lemma 7: identities and the B_{i+1} bound")
idok = True
for n in range(0, 12):
    for r in range(0, 12):
        idok &= n ** r == sum(S[r][k] * falling(n, k) for k in range(r + 1))
for i in range(0, 40):
    idok &= bell(i + 1, S) == sum(math.comb(i, r) * bell(r, S) for r in range(i + 1))
    idok &= bell(i + 1, S) <= (i + 1) ** (i + 1)
    idok &= Fr((i + 1) ** (i + 1), math.factorial(i)) <= (i + 1) * Fr(3) ** (i + 1) and (i + 1) ** (i + 1) / math.factorial(i) <= (i + 1) * E ** (i + 1) * (1 + 1e-12)
ok(idok, "n^r = sum_k S(r,k)(n)_k; B_{i+1} = sum_r C(i,r)B_r; B_n <= n^n; (i+1)^(i+1)/i! <= (i+1)e^(i+1)")
# the chain: if |Delta (N)_k| <= 5 e^k b^(k-rho) for k<=i and 0<=mu<=b then |Delta (N-mu)^i| <= 5 e^i B_{i+1} b^(i-rho)
chain = True
rng = random.Random(7)
for trial in range(300):
    b = rng.randint(5, 60); rho = rng.randint(0, 3); i = rng.randint(1, 10); mu = Fr(rng.randint(0, 1000), 1000) * b
    deltas = [Fr(0)] + [Fr(rng.choice([-1, 1])) * Fr(5) * Fr(int(E ** k * 10**6), 10**6) * Fr(b) ** k / Fr(b) ** rho for k in range(1, i + 1)]
    worst_case = sum(math.comb(i, r) * abs(mu) ** (i - r) * sum(S[r][k] * abs(deltas[k]) for k in range(r + 1)) for r in range(i + 1))
    chain &= float(worst_case) <= 5 * E ** i * bell(i + 1, S) * b ** (i - rho) * (1 + 1e-9)
ok(chain, "central-moment chain bound (300 random cases)")
# Taylor remainder |e^{iy} - sum_{i<q}(iy)^i/i!| <= |y|^q/q!
tay = True
for q in [2, 4, 6, 10]:
    for y in [0.1, 0.5, 1, 2, 5, 9]:
        s = sum((1j * y) ** i / math.factorial(i) for i in range(q))
        tay &= abs(complex(math.cos(y), math.sin(y)) - s) <= y ** q / math.factorial(q) * (1 + 1e-12)
ok(tay, "Taylor remainder bound for e^{iy}")
ok(2 * E / math.sqrt(2 * math.pi) <= 2.169 and E * E / 0.3 <= 24.64, "constants 2e/sqrt(2pi) <= 2.169, e^2/0.3 <= 24.64")

# ---------- §3 parameters of Theorem A and the Corollary ----------
print("== §3 parameters: hypotheses of Theorem A and the bound of Corollary A (log space)")
def params(lnb, ell, Om, h=0, sig=1):
    q = 2 * math.ceil(2 * E * E * Om * Om)
    rho = math.ceil(0.81 * q) + 2
    j = math.ceil(max(E * E * q, rho * lnb))
    lam = (161 * j + 53 * rho + sig + 3) * (ell + 1)
    kap = 26 * (3 * j + rho) + 1
    eta = 6 * lam + 2 * kap + 5 * h + 13
    return q, rho, j, lam, kap, eta
CA = 180
allp = True; table = []
for k in list(range(100, 400, 3)) + list(range(400, 3001, 37)):
    for mult in [1.0, 1.5, 1.999]:
        lnb = k * math.log(2) + math.log(mult); ell = k
        Lc = lnb
        Om = 0.0255 * math.exp(lnb / 6) * Lc ** (-2 / 3)
        q, rho, j, lam, kap, eta = params(lnb, ell, Om)
        lnL = lnb - math.log(5) + math.log1p(-5 * math.exp(-lnb))   # L >= (b-1)/5
        lsg = 0.5 * math.log(0.09) + lnb / 2                         # log of the lower bound 0.3 sqrt b for sigma_g
        conds = {
            "Om>=10": Om >= 10,
            "Om<=b^1/4": math.log(Om) <= lnb / 4,
            "(P) 3lam+kap+2<=L": math.log(3 * lam + kap + 2) <= lnL,
            "eta<=0.001b": math.log(eta) <= lnb + math.log(0.001),
            "eta<=34030 Om^2 lnb^2": eta <= 34030 * Om * Om * lnb * lnb,
            "j>=e^2 q": j >= E * E * q,
            "rho cond": rho * lnb >= math.log(5 * E) + 2 * math.log(q + 1) + q * (math.log(49.28 * Om) + lnb / 2),
            "q<=e*0.09b": math.log(q) <= 1 + math.log(0.09) + lnb,
            "Om<=sigma/2": math.log(Om) <= lsg - math.log(2),
        }
        for name, c in conds.items():
            if not c:
                allp = False; print("   violated:", name, "at k=", k, "mult=", mult)
        bound = (3 * math.exp(-lnb) + (6.34 * 2.0 ** (-min(q, 1000)) + 0.66 * math.exp(-lsg)) / math.pi + 3.048 / Om
                 + 2 * math.exp(math.log(eta) - lsg) / math.sqrt(2 * math.pi) + 2.42 * math.exp(math.log(eta) - 2 * lsg)
                 + math.exp(math.log(2 * Om / math.pi + 0.4) + math.log(10 * E) + (1 - rho) * lnb - lsg))  # centring term (after the check)
        target = CA * Lc ** (2 / 3) * math.exp(-lnb / 6)
        if bound > target:
            allp = False; print("   bound exceeds target at k=", k, bound, target)
        if mult == 1.0 and k in (100, 199, 400, 992, 1992, 2992):
            table.append((k, Om, q, rho, j, lam, eta, bound, target, bound / (Lc ** (2 / 3) * math.exp(-lnb / 6))))
# the least admissible base 2^100 + 1 (2^100 = 1 mod 5)
b0 = 2**100 + 1; assert b0 % 5 != 1
lnb = math.log(b0); ell = b0.bit_length() - 1; Om = 0.0255 * math.exp(lnb / 6) * lnb ** (-2 / 3)
q, rho, j, lam, kap, eta = params(lnb, ell, Om); lsg = 0.5 * math.log(0.09) + lnb / 2
cent_log2 = (math.log(2 * Om / math.pi + 0.4) + math.log(10 * E) + (1 - rho) * lnb - lsg) / math.log(2)
bound0 = (3 / b0 + (6.34 * 2.0 ** (-min(q, 1000)) + 0.66 * math.exp(-lsg)) / math.pi + 3.048 / Om
          + 2 * math.exp(math.log(eta) - lsg) / math.sqrt(2 * math.pi) + 2.42 * math.exp(math.log(eta) - 2 * lsg) + 2.0 ** max(cent_log2, -1000))
target0 = CA * lnb ** (2 / 3) * math.exp(-lnb / 6)
print(f"   b=2^100+1: Theorem A bound {bound0:.5f}, Corollary A value {target0:.5f}, centring term = 2^({cent_log2:.4g})")
allp &= bound0 <= target0 and cent_log2 < -1e5
ok(allp, f"Theorem A hypotheses and Corollary A bound <= {CA} (ln b)^(2/3) b^(-1/6) on the grid b in [2^100, 2^3000]")
for t in table:
    print(f"   b=2^{t[0]}: Omega={t[1]:.3g} q={float(t[2]):.3g} rho={float(t[3]):.3g} j={float(t[4]):.3g} lambda={t[5]:.3g} eta={t[6]:.3g} bound={t[7]:.3g} (= {t[9]:.1f} (ln b)^(2/3) b^(-1/6))")

# ---------- §4 probe: D(n) on samples of I_b ----------
print("== §4 probe: D(n) over random roots of I_b against the uniform model (g = b)")
def digits(x, b):
    out = []
    while x:
        x, r = divmod(x, b); out.append(r)
    return out
def lensum(n, b):
    return len(digits(n * n, b)) + len(digits(n ** 3, b))
def I_range(b):
    L = (b + 3) // 5
    lo, hi = b ** (L - 1), b ** L   # all of I_b lies in [b^(L-1), b^L)
    def first_ge(target):
        a, c = lo, hi
        while a < c:
            mid = (a + c) // 2
            if lensum(mid, b) >= target: c = mid
            else: a = mid + 1
        return a
    return first_ge(b), first_ge(b + 1)
probe_ok = True
rng = random.Random(20261212)
NS = 20000
print("    b  #I_b(log10)  mean    model_mu  d/se   var    model_var ratio  skew   m_skew  kurt   m_kurt")
for b in [20, 22, 23, 24, 40, 42, 43, 44, 60]:
    a, c = I_range(b)
    assert lensum(a, b) == b and lensum(c - 1, b) == b and lensum(a - 1, b) < b and lensum(c, b) > b
    vals = []
    for _ in range(NS):
        n = rng.randrange(a, c)
        vals.append(len(set(digits(n * n, b)) | set(digits(n ** 3, b))))
    m = sum(vals) / NS; v = sum((x - m) ** 2 for x in vals) / (NS - 1)
    sk = sum((x - m) ** 3 for x in vals) / NS / v ** 1.5; ku = sum((x - m) ** 4 for x in vals) / NS / v ** 2
    mu, cen = model_central_moments(b, b, 4)
    mmu = b - float(mu); mvar = float(cen[2]); msk = -float(cen[3]) / mvar ** 1.5; mku = float(cen[4]) / mvar ** 2
    se = math.sqrt(v / NS)
    print(f"   {b:3d}  {math.log10(c-a):6.1f}   {m:7.3f} {mmu:7.3f}  {(m-mmu)/se:+5.1f}  {v:6.3f} {mvar:6.3f}  {v/mvar:5.3f}  {sk:+.3f} {msk:+.3f}  {ku:.3f}  {mku:.3f}")
    probe_ok &= abs(m - mmu) <= 0.5 and 0.85 <= v / mvar <= 1.15 and abs(sk - msk) <= 0.15 and abs(ku - mku) <= 0.3
ok(probe_ok, "probe: |mean-mu_b|<=0.5, var ratio in [0.85,1.15], |skew diff|<=0.15, |kurt diff|<=0.3 (loose: the theorem is asymptotic)")

print()
print("ALL PASSED" if not FAILS else f"{len(FAILS)} FAILED: {FAILS}")
sys.exit(0 if not FAILS else 1)
