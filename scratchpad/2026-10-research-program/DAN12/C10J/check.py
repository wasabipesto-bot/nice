#!/usr/bin/env python3
"""Numerical checks for DAN12/C10J/PROOF.md (exact balance among m = 2^j blocks of the alphabet).

Run:  nice -n 19 python3 -I -u check.py > check_out.txt
Every new or changed lemma is tested where it could fail; a failure raises AssertionError (exit non-zero).
Section numbers refer to PROOF.md.  Pure Python."""
import cmath, math, random
from fractions import Fraction
from math import gcd, log, pi, sqrt, lgamma, sin, exp

TAU = 2 * pi
def e(x): return cmath.exp(1j * TAU * x)
def nrm(x):
    f = x - math.floor(x)
    return min(f, 1 - f)
def check(cond, msg):
    if not cond: print("FAIL:", msg)
    assert cond, msg
rng = random.Random(20261206)
print("check.py for C10J/PROOF.md")

def phi(t, b, th):  # (1/b) sum_d f(d) e(-dt), f(d) = e(th[block d])
    m = len(th); B = b // m
    return sum(e(th[d // B]) * e(-d * t) for d in range(b)) / b
def phi1(t, b): return sum(e(-d * t) for d in range(b)) / b
def psiB(t, B):  # |sin(pi B t)| / (B |sin(pi t)|)
    s = abs(sin(pi * t))
    return 1.0 if s < 1e-300 else abs(sin(pi * B * t)) / (B * s)
def aligned(t, b, m):  # theta making all block contributions point the same way at t
    B = b // m
    return [((c * B * t) % 1.0) for c in range(m)]

# ---------------------------------------------------------------- §2: vector statistic, Lemma 2.1, model identity
print("\n§2  e(theta.N) = F(N), DFT = product of phi(b^i alpha), model transform = (mu phi1)")
for (b, m, w) in ((8, 4, 2), (8, 2, 3), (16, 4, 2), (4, 4, 3)):
    B = b // m; th = [rng.random() for _ in range(m)]
    f = lambda d: e(th[d // B]); mu = sum(e(x) for x in th) / m
    check(abs(mu - sum(f(d) for d in range(b)) / b) < 1e-12, "mu = mean of f")
    NN = b ** w
    def F(N):
        v = 1
        for i in range(w): v *= f((N // b ** i) % b)
        return v
    for N in rng.sample(range(NN), min(NN, 20)):
        cnt = [0] * m
        for i in range(w): cnt[((N // b ** i) % b) // B] += 1
        check(abs(F(N) - e(sum(th[c] * cnt[c] for c in range(m)))) < 1e-9, "e(theta.N)=F(N)")
    for h in rng.sample(range(NN), min(NN, 12)):
        direct = sum(F(N) * e(-h * N / NN) for N in range(NN)) / NN
        prod = 1
        for i in range(w): prod *= phi(b ** i * h / NN, b, th)
        check(abs(direct - prod) < 1e-9, "Lemma 2.1 product")
        # model: middle local function constant mu -> transform mu*phi1
        directm = sum(mu ** w * e(-h * N / NN) for N in range(NN)) / NN
        prodm = 1
        for i in range(w): prodm *= mu * phi1(b ** i * h / NN, b)
        check(abs(directm - prodm) < 1e-9, "model transform")
    print(f"  b={b} m={m} w={w}: ok")

# ---------------------------------------------------------------- §3.1: envelope g_j, G_j
print("\n§3.1  envelope |phi(t)|, |phi1(t)| <= psi_B(t) and <= g_j(a) on [a/b,(a+1)/b);  G_j <= m(ln b + 2)")
def gj(a, b, m):
    q = min(a, b - 1 - a)
    return 1.0 if q == 0 else min(1.0, (m / 2) / q)
for b in (16, 32, 64, 128):
    m = 2
    while m <= b // 2:
        worst_g = 0.0; worst_psi = 0.0
        for a in range(b):
            for u in (0.0, 1e-9, 0.25, 0.5, 0.75, 1 - 1e-9):
                t = (a + u) / b
                for th in (aligned(t, b, m), [rng.random() for _ in range(m)]):
                    v = abs(phi(t, b, th))
                    if a > 0 or u > 0:
                        worst_psi = max(worst_psi, v - psiB(t, b // m))
                        check(v <= psiB(t, b // m) + 1e-12, "phi <= psi_B")
                    check(v <= gj(a, b, m) + 1e-12, f"envelope b={b} m={m} a={a}")
                    worst_g = max(worst_g, v / gj(a, b, m))
                check(abs(phi1(t, b)) <= gj(a, b, m) + 1e-12, "phi1 envelope")
                check(abs(phi1(t, b)) <= psiB(t, b // m) + 1e-12 or (a == 0 and u == 0), "phi1 <= psi_B")
        print(f"  b={b:3d} m={m:3d}: max |phi|/g_j = {worst_g:.4f}, max (|phi| - psi_B) = {worst_psi:.1e}")
        m *= 2
for k in range(3, 41):
    b = 2 ** k
    for j in range(1, k):
        m = 2 ** j; h = m // 2
        if b <= 2 ** 16:
            G = 2 * sum(1.0 if i <= h else h / i for i in range(b // 2))
        else:  # exact form: 2(h+1) + 2h (H_{b/2-1} - H_h), harmonic numbers by digamma-free asymptotics with error < 1e-9
            H = lambda n: log(n) + 0.5772156649015329 + 1 / (2 * n) - 1 / (12 * n * n)
            G = 2 * (h + 1) + 2 * h * (H(b // 2 - 1) - H(h)) if h >= 10 else \
                2 * (h + 1) + 2 * h * (H(b // 2 - 1) - sum(1 / i for i in range(1, h + 1)))
        check(1 <= G <= m * (log(b) + 2), f"G_j b={b} m={m}")
print("  G_j <= m(ln b + 2) for all b = 2^k, k = 3..40, m = 2..b/2")

# ---------------------------------------------------------------- §3.2: rho_j
print("\n§3.2  sup_{||t|| >= 1/(3b)} psi_B(t) <= rho_j = 1 - 1/(6 m^2)   (B = b/m >= 8)")
for j in range(1, 13):
    m = 2 ** j
    for B in (8, 9, 16, 64, 1024, 2 ** 20):
        b = m * B; rho = 1 - 1 / (6 * m * m)
        t0 = 1 / (3 * b); sup = 0.0; prev = 2.0
        n = 4000
        for i in range(n + 1):  # [1/(3b), 1/B]: must be decreasing
            t = t0 + (1 / B - t0) * i / n
            v = psiB(t, B); check(v <= prev + 1e-13, "psi_B decreasing on [1/(3b),1/B]"); prev = v
            sup = max(sup, v)
        for i in range(2000):  # [1/B, 1/2]: <= 1/2
            t = 1 / B + (0.5 - 1 / B) * rng.random()
            check(psiB(t, B) <= 0.5 + 1e-12, "psi_B <= 1/2 beyond 1/B")
        check(sup <= rho, f"rho_j m={m} B={B}: sup={sup}")
        if B in (8, 2 ** 20) and j in (1, 2, 3, 6, 12):
            print(f"  m={m:5d} B={B:8d}: sup psi = {sup:.8f}, rho_j = {rho:.8f}, (1-sup)*m^2 = {(1 - sup) * m * m:.5f}")
print("  (1-sup)m^2 -> pi^2/54 = %.5f: the gap below 1 is of exact order 1/m^2; no m-free rho exists" % (pi * pi / 54))

# ---------------------------------------------------------------- §3.2 remark: r = 1/(b-1)
print("\n§3.2 remark  r = 1/(b-1): ||b^i r|| = 1/(b-1) for all i; max_theta |phi(r)| = psi_B(r) close to 1")
for k in (6, 7, 9, 10):
    b = 2 ** k; r = Fraction(1, b - 1)
    for i in range(0, 60):
        check(nrm(b ** i * r) == Fraction(1, b - 1), "orbit of 1/(b-1)")
    for j in range(1, k - 2):
        m = 2 ** j; t = 1 / (b - 1)
        v = abs(phi(t, b, aligned(t, b, m)))
        check(abs(v - psiB(t, b // m)) < 1e-9, "aligned theta attains psi_B")
        check(v <= 1 - 1 / (6 * m * m), "r=1/(b-1) obeys rho_j")
        if m >= 8: check(v > 0.96, "old m-free 0.96 is false for m >= 8 at r = 1/(b-1)")
        if k == 10: print(f"  b={b} m={m:3d}: max_theta |phi(1/(b-1))| = {v:.6f}, 1 - pi^2/(6m^2) = {1 - pi * pi / (6 * m * m):.6f}")

# ---------------------------------------------------------------- §5: arc mass with g_j
print("\n§5  arc mass (Lemma 5.1'), brute force with the new g_j")
def arcset(b, w, Q, V):
    NN = b ** w; S = set()
    for q in range(1, Q + 1):
        for a in range(q):
            if gcd(a, q) != 1: continue
            c = Fraction(a * NN, q)
            for h in range(math.ceil(c - V), math.floor(c + V) + 1): S.add(h % NN)
    return S
for (b, w, Q, V, m) in ((8, 5, 2, 1, 4), (8, 6, 3, 2, 4), (16, 4, 2, 2, 4), (16, 4, 2, 2, 8), (8, 5, 3, 1, 2), (16, 5, 3, 3, 8), (4, 9, 5, 3, 2)):
    S = arcset(b, w, Q, V)
    p = math.ceil(log(2 * Q * Q) / log(b) - 1e-12); s = math.ceil(log(2 * V + 1) / log(b) - 1e-12)
    G = sum(gj(a, b, m) for a in range(b))
    def Gam(h):
        v = 1.0
        for jj in range(1, w + 1): v *= gj((h // b ** (w - jj)) % b, b, m)
        return v
    tot = sum(Gam(h) for h in S)
    bound = 4 * G ** (p + s) if p + s <= w else G ** w
    check(tot <= bound, "arc mass")
    print(f"  b={b} w={w} Q={Q} V={V} m={m}: sum Gamma = {tot:.2f} <= {bound:.1f}")

# ---------------------------------------------------------------- §8: multinomial
print("\n§8  multinomial: Lemma 8.1 (edge shift), Lemma 8.2 (Robbins bracket), Lemma 8.3 (off-centre), mode")
def lnP(n, ys, m): return lgamma(n + 1) - sum(lgamma(y + 1) for y in ys) - n * log(m)
worst = 0.0; cnt = 0
for trial in range(6000):
    m = 2 ** rng.randint(1, 4); b = m * rng.choice((16, 64, 256, 1024, 4096))
    B = b // m
    E = rng.randint(0, max(0, b // (8 * m)))
    Cs = rng.choice((0, 0, rng.randint(0, max(0, b // (8 * m) - E))))  # |x_c| <= Cs
    if Cs + E > b / (4 * m): continue
    xs = [rng.randint(-Cs, Cs) for _ in range(m - 1)]; xs.append(-sum(xs))
    if abs(xs[-1]) > Cs: continue
    s = [B + x for x in xs]
    # v: nonnegative, sum E; extreme or random
    v = [0] * m
    mode = rng.random()
    if mode < 0.3: v[rng.randrange(m)] = E
    else:
        for _ in range(E): v[rng.randrange(m)] += 1
    n = b - E
    lr = lnP(n, [s[c] - v[c] for c in range(m)], m) - lnP(b, s, m)
    lam = m * (Cs + E) / b
    eps1 = E * (lam + lam * lam) + E * E / b
    check(abs(lr) <= eps1 + 1e-9, f"Lemma 8.1 b={b} m={m} E={E} C={Cs}")
    if eps1 > 0: worst = max(worst, abs(lr) / eps1)
    # off-centre lower bound
    lo = lnP(b, s, m) - lnP(b, [B] * m, m)
    check(lo >= -sum((abs(x) + 1) ** 2 for x in xs) / B - 1e-9, "Lemma 8.3")
    cnt += 1
print(f"  {cnt} random cases: |log ratio| <= eps1 (max ratio {worst:.3f}); off-centre bound holds")
for j in range(1, 11):
    m = 2 ** j
    for k in range(j + 3, 41, 2):
        b = 2 ** k; B = b // m
        lnM = lgamma(b + 1) - m * lgamma(B + 1) - b * log(m)
        core = -(m - 1) / 2 * log(2 * pi) + m / 2 * log(m) - (m - 1) / 2 * log(b)
        tol = 1e-14 * b * log(b) + 1e-12  # float error of lgamma at this size
        check(core - m * m / (12 * b) - tol <= lnM <= core + 1 / (12 * b) + tol, f"Robbins bracket m={m} b={b}")
print("  Robbins bracket for M_j(b) holds for m = 2..1024, b up to 2^40 (to float accuracy)")
for (b, m) in ((16, 4), (12, 3), (16, 2), (24, 4)):
    B = b // m; best = lnP(b, [B] * m, m)
    def comps(n, parts):
        if parts == 1: yield (n,); return
        for i in range(n + 1):
            for rest in comps(n - i, parts - 1): yield (i,) + rest
    for c in comps(b, m): check(lnP(b, list(c), m) <= best + 1e-12, "mode")
print("  the balanced vector is the mode (exhaustive, small cases)")
cm = max(math.exp((m - 1) / 2 * log(2 * pi) - m / 2 * log(m)) for m in (2 ** j for j in range(1, 60)))
check(cm <= 1.2534, "(2pi)^((m-1)/2) m^(-m/2) <= 1.2534")
print(f"  max_m (2pi)^((m-1)/2) m^(-m/2) = {cm:.5f} (at m = 2)")

# ---------------------------------------------------------------- §7/§9: exponent arithmetic and constants
print("\n§7/§9  exponent bookkeeping and the conditions")
for j in range(1, 40):
    m = 2 ** j
    K1, K2, D = 78 * m + 4, 232 * m + 5, 233 * m + 8
    for k in (721, 722, 1000, 36369):
        # Q_T0 = 2^240 b^(3+78m) <= b^K1 ; V_T0 = 2^719 b^(4+232m) <= b^K2
        check(240 / k + 3 + 78 * m <= K1 and 719 / k + 4 + 232 * m <= K2, "K1,K2")
        p = math.ceil(481 / k + 6 + 156 * m - 1e-12); s = math.ceil(721 / k + 4 + 232 * m - 1e-12)
        check(p <= 156 * m + 7 and s <= 232 * m + 5 and p <= D and s <= D and K1 <= D, "p,s,D")
        check(K2 - D - 1 == -m - 4, "dyadic exponent")
    F = Fraction
    check(F(776 * m + 24, 2328) == F(m, 3) + F(24, 2328), "G exponent")
    check(-F(2 * m, 3) + F(28, 2328) + F(m - 1, 2) == -F(m, 6) - F(1, 2) + F(28, 2328), "final exponent")
    check(-F(m + 2) + F(776 * m + 24, 2328) == -F(2 * m, 3) - 2 + F(24, 2328), "E_big exponent")
check(float(Fraction(1, 2) - Fraction(28, 2328)) > 0.4879, "0.4879")
print("  K1 = 78m+4, K2 = 232m+5, D = 233m+8, p <= 156m+7, s <= 232m+5 verified for m = 2..2^39")

def Phi(k, j): return k * log(2) - 2328 * (j * log(2) + log(k * log(2) + 2))
k0s = {}
for j in range(1, 3001):
    # Phi_j increasing for k >= 3356; least k with Phi >= 0 by bisection
    lo, hi = 3356, 10 ** 8
    check(Phi(hi, j) >= 0, "upper")
    while lo < hi:
        mid = (lo + hi) // 2
        if Phi(mid, j) >= 0: hi = mid
        else: lo = mid + 1
    k0 = lo
    check(k0 <= 2400 * j + 36369, f"k0(j) <= 2400 j + 36369, j={j}")
    check(Phi(2400 * j + 36369, j) > 0, "closed form")
    k0s[j] = k0
    # derived conditions at k = k0 (they only improve with k): work in log2
    k = k0; m = 2 ** j; L2b = k
    logX = j * log(2) + log(k * log(2) + 2)  # X = m (k ln 2 + 2)
    check(L2b * log(2) >= 2328 * logX - 1e-6, "b >= X^2328")
    E = 932 * m + 32
    check(log(3000) + 4 * j * log(2) + log(k * log(2)) <= L2b * log(2), "B4 via b >= 3000 m^4 k ln2")
    check(2 * j * log(2) + log(E) <= L2b * log(2), "m^2 E <= b")
    check(log(m + 2) + 2 * log(E) <= L2b * log(2), "(m+2)E^2 <= b")
    check(log(466 * m + 18) + log(100) <= L2b * log(2), "0.01 b >= 466m + 18")
    check(2 * j * log(2) + log(1e6) <= L2b * log(2), "m^2 <= b/10^6")
print("  k0(j) = least k with Phi_j(k) >= 0:", {jj: k0s[jj] for jj in (1, 2, 3, 4, 5, 6, 8, 10, 20, 100, 1000, 3000)})
print("  k0(j) <= 2400 j + 36369 for j <= 3000; derived conditions (B4), (C2) hold at k0(j)")
check(k0s[1] == 36368 and 36368 % 4 == 0, "least k with 4 not dividing k is 36369 for j = 1, as in C10")
# convexity argument for the closed form: psi(j) = Phi(2400j+36369, j) convex in j, min > 0
psi = lambda jj: (72 * jj + 36369) * log(2) - 2328 * log((2400 * jj + 36369) * log(2) + 2)
jm = min(range(1, 200), key=psi)
check(psi(jm) > 500, "closed-form minimum")
print(f"  psi(j) = Phi_j(2400j+36369) is convex with minimum {psi(jm):.1f} at j = {jm}")
for j in (1, 2, 3, 5, 10):
    m = 2 ** j; E = 932 * m + 32; k = k0s[j] + (1 if k0s[j] % 4 == 0 else 0)
    l10b = k * math.log10(2)
    a = math.log10(2 * (m + 2) * E * E) - l10b
    bexp = math.log10(220) - (m / 6 + 0.4879) * l10b
    print(f"  j={j}: at k={k}: eps_j(b) = 10^{a:.1f} + 10^{bexp:.1f}")
print("\nall checks passed")
