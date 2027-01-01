# t4_box.py -- second referee of S2L-A1: exact evaluation of Case-B box sums at a toy base (b = 14) with theta != 0,
# phased masks with different characters per position plus exceptional masks (T), bottom, mid, core, high-guard
# and top blocks, real offsets lambda, against each step of Theorem 3's chain (Steps 1-6), and the order-of-summation
# mutants. Also Lemma 1 by brute-force DFT at a smaller size. Own program, pure Python; exact rationals/integers for
# every phase argument, floats only for the exponential.
import cmath, math, random, sys
from fractions import Fraction as Fr
from math import gcd, floor

TAU = 2 * math.pi
random.seed(314159)

def ex(x):  # e(x) for an exact rational or int, reduced mod 1 first
    return cmath.exp(1j * TAU * float(x % 1))

def phi(f, x):  # atom, x exact
    b = len(f); xf = float(x % 1)
    return sum(f[z] * cmath.exp(-1j * TAU * xf * z) for z in range(b)) / b

def digits(X, b, L):
    return [(X // b ** i) % b for i in range(L)]

def kappa(y, b, W):  # b^-W sum_{z<b^W} e(-yz), y exact
    y = y % 1
    if y == 0:
        return 1.0 + 0j
    num = 1 - ex(-y * b ** W)
    den = 1 - ex(-y)
    return num / den / b ** W

class Word:
    def __init__(self, b, L, G, w, v, T, Theta, centre=None):
        self.b, self.L, self.G, self.w, self.v = b, L, G, w, v
        self.W = L - 2 * G
        self.D = b ** L
        self.f = []
        for i in range(L):
            if i in T:
                self.f.append([cmath.exp(1j * TAU * random.random()) * random.random() ** 0.3 for _ in range(b)])
            else:
                be = random.random() if centre is None else float((b ** i * centre) % 1)
                xi = cmath.exp(1j * TAU * random.random())
                self.f.append([xi * cmath.exp(1j * TAU * be * z) for z in range(b)])
        self.Theta = Theta
        self.core = range(G, G + self.W)
        self._Mt = {}

    def Mtil(self, x):  # core transform, product structure
        v = 1.0 + 0j
        for i in self.core:
            v *= phi(self.f[i], self.b ** (i - self.G) * x)
        return v

    def PMtil(self, x):
        s = 0j
        for th in self.Theta:
            if th not in self._Mt:
                self._Mt[th] = self.Mtil(th)
            s += self._Mt[th] * kappa(x - th, self.b, self.W)
        return s

    def blocks(self, t):  # t exact rational: returns Bot, Mid, Hg, Top, Mtil(b^G t), PMtil(b^G t)
        b, G, w, v, L = self.b, self.G, self.w, self.v, self.L
        Bot = Mid = Hg = Top = 1.0 + 0j
        for i in range(0, w): Bot *= phi(self.f[i], b ** i * t)
        for i in range(w, G): Mid *= phi(self.f[i], b ** i * t)
        for i in range(G + self.W, L - v): Hg *= phi(self.f[i], b ** i * t)
        for i in range(L - v, L): Top *= phi(self.f[i], b ** i * t)
        xG = b ** G * t
        return Bot, Mid, Hg, Top, self.Mtil(xG), self.PMtil(xG)

    # brute-force masks for Lemma 1
    def Phi(self, X):
        dg = digits(X, self.b, self.L); v = 1.0 + 0j
        for i in range(self.L): v *= self.f[i][dg[i]]
        return v

    def Psi(self, X):
        b, G, W, L = self.b, self.G, self.W, self.L
        dg = digits(X, b, L); v = 1.0 + 0j
        for i in list(range(G)) + list(range(G + W, L)): v *= self.f[i][dg[i]]
        y = (X // b ** G) % b ** W
        s = 0j
        for th in self.Theta:
            if th not in self._Mt:
                self._Mt[th] = self.Mtil(th)
            s += self._Mt[th] * ex(th * y)
        return v * s

def Theta_of(H, b):
    out = []
    for q in range(1, H + 1):
        if gcd(q, b) == 1:
            for u in range(q):
                if gcd(u, q) == 1:
                    out.append(Fr(u, q))
    return out

def lemma1_check(out):
    b, H = 14, 5
    Th = Theta_of(H, b)
    wd = Word(b, 4, 1, 1, 1, {2}, Th)  # L=4, G=1, core W=2
    D = wd.D
    worst_phi = worst_psi = 0.0
    for k in random.sample(range(D), 40):
        t = Fr(k, D)
        bPhi = sum(wd.Phi(X) * ex(-t * X) for X in range(D)) / D
        bPsi = sum(wd.Psi(X) * ex(-t * X) for X in range(D)) / D
        Bot, Mid, Hg, Top, Mt, PMt = wd.blocks(t)
        g = Bot * Mid * Hg * Top
        worst_phi = max(worst_phi, abs(bPhi - g * Mt))
        worst_psi = max(worst_psi, abs(bPsi - g * PMt))
    out.append(f"Lemma 1 brute DFT, b=14, L=4, G=1, W=2, H=5 (|Theta|={len(Th)}), 40 random k: max |Phi^ - formula| = {worst_phi:.2e}, |Psi^ - formula| = {worst_psi:.2e}")

def box_test(out, W2, W3, theta, d, a, B, nrange, label, v=1, aligned=True):
    b, w, G = 14, 1, 2
    H = 5
    Th = Theta_of(H, b)
    T2, T3 = {1, 4}, {0, 12}   # exceptional positions: mid of word 2, core of word 2; bottom and top of word 3
    cen = [theta[j] + Fr(a[j], 2 ** d) / b ** w for j in range(2)] if aligned else [None, None]
    w2 = Word(b, W2 + 2 * G, G, w, v, T2, Th, cen[0])
    w3 = Word(b, W3 + 2 * G, G, w, v, T3, Th, cen[1])
    words = (w2, w3)
    n0, n1 = nrange
    band = [n for n in range(n0, n1) if (n * n + n ** 3) % (b - 1) == 0]
    for n in (band[0], band[-1]):
        assert b ** (w2.L - 1) <= n * n < w2.D and b ** (w3.L - 1) <= n ** 3 < w3.D
    classes = sorted(set(n % (b - 1) for n in band))
    q = max(th.denominator for th in theta)
    q = q * 1
    from math import lcm
    q = lcm(theta[0].denominator, theta[1].denominator)
    Dd = 2 ** d
    bw = b ** w
    # centres without l
    r0 = [theta[j] + Fr(a[j], Dd) / bw for j in range(2)]
    # lambda sets: k_j integer with |k_j - D_j r_j| <= B, r_j = r0_j + l_j/b^w ; D_j l_j / b^w integer
    def lam_set(j):
        Dj = words[j].D
        c = Dj * r0[j]
        ks = range(math.ceil(c - B), math.floor(c + B) + 1)
        return [k - c for k in ks]
    lams = [lam_set(0), lam_set(1)]
    # precompute n-phases
    sq = [n * n for n in band]; cu = [n ** 3 for n in band]
    D2, D3 = w2.D, w3.D
    # --- X_direct = sum_{l, lambda} C^(k) N(k)
    E2cache = {}; E3cache = {}
    def Evec(cache, k, pw, D):
        if k not in cache:
            cache[k] = [cmath.exp(1j * TAU * ((k * x) % D) / D) for x in pw]
        return cache[k]
    Xdir = 0j; abs_l = 0.0; abs_lam = 0.0
    Fvals = {}; Topvals = {}
    l_indep_max = 0.0
    for lam2 in lams[0]:
        for lam3 in lams[1]:
            inner = 0j
            for l2 in range(bw):
                for l3 in range(bw):
                    t2 = r0[0] + Fr(l2, bw) + lam2 / D2
                    t3 = r0[1] + Fr(l3, bw) + lam3 / D3
                    k2 = t2 * D2; k3 = t3 * D3
                    assert k2.denominator == 1 and k3.denominator == 1
                    k2 = int(k2) % D2; k3 = int(k3) % D3
                    B2 = w2.blocks(t2); B3 = w3.blocks(t3)
                    Delta = B2[4] * B3[4] - B2[5] * B3[5]
                    Chat = B2[0] * B2[1] * B2[2] * B2[3] * B3[0] * B3[1] * B3[2] * B3[3] * Delta
                    e2 = Evec(E2cache, k2, sq, D2); e3 = Evec(E3cache, k3, cu, D3)
                    N = sum(x * y for x, y in zip(e2, e3))
                    inner += Chat * N
                    abs_l += abs(Chat * N)
                    F = B2[1] * B2[2] * B3[1] * B3[2] * Delta
                    key = (lam2, lam3)
                    if key not in Fvals:
                        Fvals[key] = F; Topvals[key] = B2[3] * B3[3]
                    else:
                        l_indep_max = max(l_indep_max, abs(F - Fvals[key]) + abs(B2[3] * B3[3] - Topvals[key]))
            Xdir += inner
            abs_lam += abs(inner)
    # --- Step 2 form: sum_lambda F(t) Top(t) sum_n P(n) prod e(lambda_j (n^j - z_j)/D_j)
    def g(word, z):
        v_ = 1.0 + 0j
        for i in range(word.w):
            v_ *= word.f[i][(z // b ** i) % b]
        return v_
    Pn = []
    for n in band:
        p_ = 1.0 + 0j
        for j, (word, pw) in enumerate(((w2, n * n), (w3, n ** 3))):
            z = pw % bw
            p_ *= g(word, z) * ex(-theta[j] * z) * ex(theta[j] * pw) * ex(Fr(a[j] * (pw // bw), Dd))
        Pn.append(p_)
    X2 = 0j
    for (lam2, lam3), F in Fvals.items():
        s = 0j
        for idx, n in enumerate(band):
            s += Pn[idx] * ex(lam2 * (sq[idx] - sq[idx] % bw) / D2 + lam3 * (cu[idx] - cu[idx] % bw) / D3)
        X2 += F * Topvals[(lam2, lam3)] * s
    # --- Step 3: F0 = F at lambda = 0, sup |F - F0| vs 70 H^2 B b^-v
    t20 = r0[0]; t30 = r0[1]
    B20 = w2.blocks(t20); B30 = w3.blocks(t30)
    F0 = B20[1] * B20[2] * B30[1] * B30[2] * (B20[4] * B30[4] - B20[5] * B30[5])
    dF = max(abs(F - F0) for F in Fvals.values())
    # --- Step 4: completion, CRT
    p0 = q * bw * Dd
    def P_of(n):
        p_ = 1.0 + 0j
        for j, (word, pw) in enumerate(((w2, n * n), (w3, n ** 3))):
            z = pw % bw
            p_ *= g(word, z) * ex(-theta[j] * z) * ex(theta[j] * pw) * ex(Fr(a[j] * (pw // bw), Dd))
        return p_
    Ec = {}; crt_err = 0.0; Ecop = {}
    for c in classes:
        Ec[c] = sum(P_of(c + (b - 1) * m) for m in range(p0)) / p0
        Ecop[c] = sum(ex(theta[0] * (c + (b - 1) * m) ** 2 + theta[1] * (c + (b - 1) * m) ** 3) for m in range(q)) / q
    E2v = 0j
    for n in range(bw * Dd):
        p_ = 1.0 + 0j
        for j, (word, pw) in enumerate(((w2, n * n), (w3, n ** 3))):
            z = pw % bw
            p_ *= g(word, z) * ex(-theta[j] * z) * ex(Fr(a[j] * (pw // bw), Dd))
        E2v += p_
    E2v /= bw * Dd
    crt_err = max(abs(Ec[c] - Ecop[c] * E2v) for c in classes)
    # partial summation check per (lambda, c)
    ps_worst = 0.0
    for (lam2, lam3) in Fvals:
        for c in classes:
            idxs = [i for i, n in enumerate(band) if n % (b - 1) == c]
            lhs = sum(Pn[i] * ex(lam2 * (sq[i] - sq[i] % bw) / D2 + lam3 * (cu[i] - cu[i] % bw) / D3) for i in idxs)
            rhs = Ec[c] * sum(ex(lam2 * sq[i] / D2 + lam3 * cu[i] / D3) for i in idxs)
            bound = p0 * (2 + 8 * math.pi * B) + len(idxs) * 2 * 2 * math.pi * B * bw / min(D2, D3)
            ps_worst = max(ps_worst, abs(lhs - rhs) / bound)
    # --- Step 5: T(n) = sum_lambda Top(t_lambda) e(psi_lambda(n)); |T(n)| <= (3 + ln(2B+2))^2
    Tmax = 0.0
    Xmain = 0j
    for c in classes:
        idxs = [i for i, n in enumerate(band) if n % (b - 1) == c]
        sT = 0j
        for i in idxs:
            Tn = sum(Topvals[(l2_, l3_)] * ex(l2_ * sq[i] / D2 + l3_ * cu[i] / D3) for (l2_, l3_) in Fvals)
            Tmax = max(Tmax, abs(Tn))
            sT += Tn
        Xmain += F0 * Ec[c] * sT
    # --- Step 6 ingredients
    x = [(bw * theta[j] + Fr(a[j], Dd)) % 1 for j in range(2)]
    Lx = 1.0
    for j, word in enumerate(words):
        for i in range(w, G):
            Lx *= abs(phi(word.f[i], b ** (i - w) * x[j]))
    Lx_nonphased_note = ""
    maxEcop = max(abs(Ecop[c]) for c in classes)
    om = len([p for p in range(2, q + 1) if q % p == 0 and all(p % r for r in range(2, p))])
    Ecop_bound = 2.2 ** om * (b - 1) ** 0.75 * q ** -0.25
    E2_bound = 2.2 * 2 ** (-max(d - 2 * w, 0) / 4)
    main_bound = len(band) * (3 + math.log(2 * B + 2)) ** 2 * abs(F0) * abs(E2v) * maxEcop
    out.append(f"[{label}] aligned={aligned} b=14 L2={w2.L} L3={w3.L} G={G} w={w} v={v} H={H} B={B} theta=({theta[0]},{theta[1]}) q={q} d={d} a={a}; |band|={len(band)} classes={classes} p0={p0}")
    out.append(f"  Step 1: F and Top independent of l: max deviation {l_indep_max:.2e}")
    out.append(f"  Step 2: X_direct = {Xdir:.6f}; Step-2 form = {X2:.6f}; |difference| = {abs(Xdir - X2):.2e}")
    out.append(f"  Step 3: sup_lambda |F - F0| = {dF:.3e}  vs 70 H^2 B b^-v = {70 * H * H * B / b ** v:.3e}")
    out.append(f"  Step 4: CRT E_c(P) = E_c^cop * E_2 on a full period: max error {crt_err:.2e}; partial summation: max actual/bound = {ps_worst:.3f}")
    out.append(f"  Step 5: max_n |T(n)| = {Tmax:.4f} vs (3+ln(2B+2))^2 = {(3 + math.log(2 * B + 2)) ** 2:.4f}")
    out.append(f"  Step 6: |F0| = {abs(F0):.4e} <= 3 L(x) = {3 * Lx:.4e}: {abs(F0) <= 3 * Lx + 1e-12}; |E_2| = {abs(E2v):.4f} <= {E2_bound:.4f}: {abs(E2v) <= E2_bound}; max_c|E_c^cop| = {maxEcop:.4f} <= {Ecop_bound:.4f}: {maxEcop <= Ecop_bound}")
    out.append(f"  chain: |X_main| = {abs(Xmain):.4f} <= |band|(3+ln(2B+2))^2|F0||E_2|max|E^cop| = {main_bound:.4f}: {abs(Xmain) <= main_bound + 1e-9}; actual |X_direct - X_main| = {abs(Xdir - Xmain):.4f}")
    out.append(f"  |X_direct| = {abs(Xdir):.4f}; |X_direct|/|band| = {abs(Xdir)/len(band):.4e}")
    out.append(f"  MUTANTS (order of summation): sum_lambda |sum_l C N| = {abs_lam:.4f} ({abs_lam/max(abs(Xdir),1e-300):.1f}x); sum_(l,lambda) |C N| = {abs_l:.4f} ({abs_l/max(abs(Xdir),1e-300):.1f}x)")

if __name__ == "__main__":
    out = []
    which = sys.argv[1] if len(sys.argv) > 1 else "all"
    if which in ("l1", "all"):
        lemma1_check(out)
    if which in ("box", "all"):
        box_test(out, 5, 9, (Fr(1, 3), Fr(2, 3)), 2, (1, 2), 4, (40000, 52000), "box 1")
        box_test(out, 5, 9, (Fr(1, 5), Fr(0)), 3, (2, 1), 8, (40000, 46000), "box 2", v=2)
        box_test(out, 5, 9, (Fr(2, 3), Fr(1, 5)), 3, (3, 4), 8, (40000, 46000), "box 3", v=2)
        box_test(out, 5, 9, (Fr(0), Fr(0)), 3, (1, 1), 8, (40000, 46000), "box 4 theta=0", v=2)
    if which == "small":
        box_test(out, 5, 9, (Fr(1, 3), Fr(2, 3)), 2, (1, 2), 2, (40000, 41000), "small")
    print("\n".join(out))
