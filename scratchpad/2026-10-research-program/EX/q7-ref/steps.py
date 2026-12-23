# Referee checks for Theorem W / Corollary Q (EX/Q-FOURFOLD.md), small exact tests in pure Python.
# Usage: python3 -I steps.py   (prints one line per test with the worst ratio; ratio <= 1 means the step held)
import cmath, math, random, sys

random.seed(20261223)
TAU = 2 * math.pi
def e(x): return cmath.exp(1j * TAU * x)
def digits_window(m, mu, Q, b): return (m // b**mu) % Q

out = []
def rep(name, val, note=""):
    out.append(f"{name}: {val} {note}")
    print(out[-1]); sys.stdout.flush()

# ---------- T1: Step 0 (g-hat = F-hat * D), Step 3 expansion G(n) = sum_H g^(H) e(H n^2/b^lam), V3 incl. s < 0
def t1(b, mu, w, trials_n=40):
    lam = mu + w; M = b**lam; Q = b**w
    F = [complex(random.uniform(-1, 1), random.uniform(-1, 1)) / 1.5 for _ in range(Q)]
    Fh = [sum(F[y] * e(-h * y / Q) for y in range(Q)) / Q for h in range(Q)]
    g = [F[(m // b**mu) % Q] for m in range(M)]
    gh = [sum(g[m] * e(-H * m / M) for m in range(M)) / M for H in range(M)]
    err1 = 0.0
    for H in range(M):
        D = sum(e(-H * c / M) for c in range(b**mu)) / b**mu
        err1 = max(err1, abs(gh[H] - Fh[H % Q] * D))
    err2 = 0.0
    for _ in range(trials_n):
        n = random.randrange(-3 * M, 3 * M)
        G = F[(n * n // b**mu) % Q]
        S = sum(gh[H] * e(H * (n * n % M) / M) for H in range(M))
        err2 = max(err2, abs(S - G))
    return err1, err2

e1, e2 = 0, 0
for (b, mu, w) in [(3, 2, 3), (3, 1, 4), (5, 1, 2), (5, 2, 2), (7, 1, 2)]:
    a, c = t1(b, mu, w); e1 = max(e1, a); e2 = max(e2, c)
rep("T1a Step0 ghat=Fhat*D max abs error", f"{e1:.2e}")
rep("T1b Step3 G(n)=sum ghat e(Hn^2/b^lam) max abs error", f"{e2:.2e}")

# V3 exact (integers), including negative s and n+s b^mu possibly negative
bad = 0; cnt = 0
for (b, L, rho, sig, kap) in [(3, 4, 1, 1, 1), (3, 5, 2, 2, 1), (5, 4, 1, 2, 1), (7, 3, 1, 1, 1), (5, 5, 2, 1, 2)]:
    mu = L - sig; w = rho + sig + 1 + kap; Q = b**w
    W = lambda m: (m * m // b**mu) % Q
    for n in range(b**(L - 1), b**L):
        X = W(n); Y = (W(n + 0) * 0 + ((n + 0) ** 2 // b**mu)) % Q  # placeholder overwritten below
        for r in range(1, b**rho):
            Y = (((n + r) ** 2) // b**mu - (n * n) // b**mu) % Q
            for s in list(range(1, b**sig)) + [-t for t in range(1, b**sig)]:
                Z = (2 * s * n + s * s * b**mu) % Q
                t = s * b**mu
                ok = (W(n + r) == (X + Y) % Q and W(n + t) == (X + Z) % Q and W(n + r + t) == (X + Y + Z + 2 * r * s) % Q)
                cnt += 1; bad += (not ok)
rep("T1c V3 box identity (exact, s<0 included)", f"{bad} failures / {cnt}")

# ---------- T6: Lemma V (van der Corput with step q) and nonnegativity of its bracket
worst = 0.0; minbr = 1e9
for trial in range(300):
    N0 = random.randint(5, 60); q = random.randint(1, 5); H = random.randint(1, 8)
    z = [e(random.random()) * random.random() if trial % 3 else e(0.37 * k * k / 7) for k in range(N0)]
    y = lambda n: z[n] if 0 <= n < N0 else 0
    lhs = abs(sum(z)) ** 2
    br = 0
    for h in range(-H + 1, H):
        br += (1 - abs(h) / H) * sum(y(n + q * h) * y(n).conjugate() for n in range(N0))
    rhs = ((N0 + q * (H - 1)) / H) * br.real
    minbr = min(minbr, br.real);
    if abs(br.imag) > 1e-9: print("imag bracket!", br)
    worst = max(worst, lhs / rhs if rhs > 0 else (0 if lhs == 0 else 1e9))
rep("T6a Lemma V worst ratio LHS/RHS", f"{worst:.6f}")
rep("T6b min bracket (must be >= 0: used for Cauchy-Schwarz over r)", f"{minbr:.4e}")

# ---------- T6c: Corollary Q step 3/4: truncation set count and the U(r,s) identity with Phi_lambda
def digit(m, j, b): return (m // b**j) % b
worst_tr = 0.0; bad_id = 0; tot_id = 0
for (b, L, rho, sig, kap) in [(3, 6, 1, 1, 1), (3, 6, 2, 1, 1), (5, 4, 1, 1, 1), (5, 5, 1, 1, 2), (7, 4, 1, 1, 1)]:
    mu = L - sig; lam = L + rho + 1 + kap; w = lam - mu; Q = b**w
    phi = [[e(random.random()) for d in range(b)] for j in range(2 * L + 2)]
    def Phi(m, upto):
        m2 = m * m; p = 1
        for j in range(upto):
            p *= phi[j][digit(m2, j, b)]
        return p
    def Fw(y):
        p = 1
        for i in range(w):
            p *= phi[mu + i][digit(y, i, b)]
        return p
    G = lambda m: Fw((m * m // b**mu) % Q)
    lo, hi = b**(L - 1), b**L
    for (X0, X1) in [(lo, hi), (lo + (hi - lo) // 3, hi - (hi - lo) // 5)]:
        N0 = X1 - X0; beta0 = b**L / N0
        Bset = [n for n in range(X0, X1) if (n * n) % b**lam >= b**lam - b**(L + rho + 1)]
        tau_tr = b**(1 - kap) / 2 + b**(-rho - 1 - kap) + b**(rho + 2 - L) / 2 + b**(-L)
        worst_tr = max(worst_tr, (len(Bset) / N0) / (beta0 * tau_tr))
        Bs = set(Bset)
        for r in range(1, b**rho):
            for n in range(X0, X1 - r):
                if n in Bs: continue
                # digits >= lam of n^2 and (n+r)^2 agree
                if (n * n) // b**lam != ((n + r) ** 2) // b**lam: bad_id += 1
            for s in list(range(1, b**sig)) + [-t for t in range(1, b**sig)]:
                t = s * b**mu
                for n in range(X0, X1):
                    if not (X0 <= n + r < X1 and X0 <= n + t < X1 and X0 <= n + r + t < X1): continue
                    zt = Phi(n + r + t, lam) * Phi(n + t, lam).conjugate()
                    z0 = Phi(n + r, lam) * Phi(n, lam).conjugate()
                    lhs = zt * z0.conjugate()
                    rhs = G(n) * G(n + r).conjugate() * G(n + t).conjugate() * G(n + r + t)
                    tot_id += 1
                    if abs(lhs - rhs) > 1e-9: bad_id += 1
rep("T6c truncation count |B|/N0 / (beta0*tau_tr) worst", f"{worst_tr:.4f}")
rep("T6d top-digit agreement off B and U(r,s) identity", f"{bad_id} failures / {tot_id} identity checks")

# ---------- T7: Corollary Q step 5: E_{b^kappa}(F) <= 2 prod_{i<w-kappa} sup|phihat_i|^2
def supphi(ph, b, grid=3000):
    best = 0
    for t in range(grid):
        x = t / grid
        v = abs(sum(ph[d] * e(-d * x) for d in range(b))) / b
        best = max(best, v)
    return best
worst7 = 0.0
for (b, w, kap) in [(5, 3, 1), (5, 4, 1), (5, 4, 2), (7, 3, 1), (3, 5, 2), (3, 6, 1)]:
    Q = b**w
    for trial in range(4):
        phis = []
        for i in range(w):
            mode = (i + trial) % 3
            if mode == 0: phis.append([e(random.randint(1, b - 1) * d * d / b) for d in range(b)])
            elif mode == 1: phis.append([e(random.random()) for d in range(b)])
            else: phis.append([1.0 for d in range(b)])
        F = []
        for y in range(Q):
            p = 1
            for i in range(w): p *= phis[i][digit(y, i, b)]
            F.append(p)
        Fh2 = [abs(sum(F[y] * e(-h * y / Q) for y in range(Q)) / Q) ** 2 for h in range(Q)]
        T = b**kap
        E = max(sum(Fh2[(h0 + d) % Q] for d in range(T)) for h0 in range(Q))
        bound = 2
        for i in range(w - kap): bound *= supphi(phis[i], b, 600) ** 2
        worst7 = max(worst7, E / bound)
rep("T7 E_{b^kappa}(F) / (2 prod sup|phihat|^2) worst (grid sup: ratio slightly overstated)", f"{worst7:.4f}")

# ---------- T8: P4, sup_beta |mean e(c d^2/b + beta d)| <= (3+ln b)/sqrt b
worst8 = 0.0
for b in [3, 5, 7, 11, 13, 17, 19, 23, 29, 31, 37, 41, 43, 47]:
    for c in range(1, b):
        best = 0
        for t in range(600):
            x = t / 600
            best = max(best, abs(sum(e(c * d * d / b + x * d) for d in range(b))) / b)
        worst8 = max(worst8, best / ((3 + math.log(b)) / math.sqrt(b)))
rep("T8 P4 flat bound worst ratio", f"{worst8:.4f}")

# ---------- T9: is Theorem W ever non-vacuous at computable size? minimise the error terms (F = 0 makes E = 0)
def errterms(b, L, rho, sig, kap, dl, eta, k):
    mu = L - sig; w = rho + sig + 1 + kap; lam = mu + w
    j = -(-(2 * w + eta) // k)
    if not (mu >= w + rho + dl + j + 2 and k <= b**dl): return None
    Ld = 3.5 + dl * math.log(b)
    car = 8 * k * b**(-dl) + 19 * (1 + mu * math.log(b)) * b**(-mu / 2)
    tail = 4 * Ld**3 * b**(-eta)
    off = Ld**4 * (math.sqrt(8) * b**((4 * w + dl + j - mu) / 2) + math.sqrt(7.5 + 3 * lam * math.log(b)) * b**(2 * w - L / 2)
                   + math.sqrt(4.5 * (1 + lam * math.log(b))) * b**((5 * w + mu) / 2 - L))
    near = 1.5 * Ld**3 * b**(5 * w / 2 - L)
    return car + tail + off + near
for b in [3, 5, 7]:
    first = None
    for L in range(4, 120):
        best = None
        for rho in range(1, 3):
            for sig in range(1, 3):
                for kap in range(1, 3):
                    for dl in range(1, 9):
                        for eta in range(1, 21):
                            for k in [kk for kk in (1, 2, 3, 5, 8, 13, 21, 34, 55) if kk <= b**dl]:
                                v = errterms(b, L, rho, sig, kap, dl, eta, k)
                                if v is not None and (best is None or v < best): best = v
        if best is not None and best < 1:
            first = (L, best); break
    rep(f"T9 b={b}: smallest L with error terms < 1 (rho=sig=kap<=2)", f"{first}", "(n ranges over b^L: not computable)")
