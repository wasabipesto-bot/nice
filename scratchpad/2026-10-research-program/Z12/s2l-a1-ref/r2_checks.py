"""r2_checks.py -- referee checks for S2L-A1 (pure Python, no third-party modules).
Sections (each prints a header and PASS/FAIL lines):
  A  Lemma 10(b): coprime complete sums, odd q > 1 (incl. q sharing factors with b-1), all classes c mod b-1
  B  Step 4: CRT split E_c(P) = E_c^cop * E_2 on a true complete period, theta != 0, w = 1, 2
  C  Step 2: the l-sum identity with theta != 0, offsets, w = 1, 2; and Lemma 1 against a direct DFT
  D  Lemma 13: spacing / y determines theta / fibre sizes, by enumeration; mutant with 8 -> 1
  E  Lemma 13 numerically (phased masks) against its bound
  F  Lemma 11: lift sums vs prod c; non-phased two-lift sum reaching sqrt 2
  G  Lemma 12: sigma <= 4 + ln b for phased masks; non-phased chirp mutant
  H  Step 5: Dirichlet-kernel average <= 3 + ln(2B+2)
  I  Lemma 3: points of Theta near x
  J  Part 5(a): gamma_3(F)
  K  Lemma 10(a): conditional sums at w = 2, 3 and d up to 12 (random sample) + floor identity
"""
import cmath, math, random, sys
from fractions import Fraction as Fr
from math import gcd

def e(x):
    if isinstance(x, Fr): x = x - (x.numerator // x.denominator)
    return cmath.exp(2j * math.pi * float(x)) if not isinstance(x, complex) else cmath.exp(2j * math.pi * x)
def omega(q):
    c, p = 0, 2
    while p * p <= q:
        if q % p == 0:
            c += 1
            while q % p == 0: q //= p
        p += 1
    return c + (1 if q > 1 else 0)
random.seed(20270101)
BASES = [10, 14, 22, 34, 38]
fails = 0
def report(name, ok, info=""):
    global fails
    if not ok: fails += 1
    print(("PASS " if ok else "FAIL ") + name + ("  " + info if info else ""))
    sys.stdout.flush()

# ---------------- A ----------------
print("== A: Lemma 10(b) coprime complete sums")
for b in BASES:
    qs = [q for q in range(3, 36, 2) if gcd(q, b) == 1]
    extra = {10: [81], 14: [169], 22: [63], 34: [99], 38: [37 * 3]}[b]
    qs += extra
    worst_r1 = worst_r2 = 0.0; arg = None
    for q in qs:
        w = omega(q)
        tab = [e(Fr(k, q)) for k in range(q)]
        for c in range(b - 1):
            ns = [(c + (b - 1) * m) % q for m in range(q)]
            n2 = [n * n % q for n in ns]; n3 = [n * n * n % q for n in ns]
            for U2 in range(q):
                for U3 in range(q):
                    if gcd(gcd(U2, U3), q) != 1: continue
                    s = sum(tab[(U2 * a + U3 * bb) % q] for a, bb in zip(n2, n3))
                    s = abs(s) / q
                    A = U3 * (b - 1) ** 3; C = (b - 1) ** 2 * (U2 + 3 * U3 * c)
                    g = gcd(gcd(q, A), C)
                    r1 = s / (2.2 ** w * (q / g) ** -0.25)
                    r2 = s / (2.2 ** w * (b - 1) ** 0.75 * q ** -0.25)
                    if r1 > worst_r1: worst_r1, arg = r1, (q, c, U2, U3, round(s, 4))
                    worst_r2 = max(worst_r2, r2)
    report(f"b={b}: |E^cop| <= 2.2^w (q/gcd(q,A,C))^(-1/4)", worst_r1 <= 1 + 1e-9, f"max ratio {worst_r1:.4f} at (q,c,U2,U3,|E|)={arg}")
    report(f"b={b}: |E^cop| <= 2.2^w (b-1)^(3/4) q^(-1/4)", worst_r2 <= 1 + 1e-9, f"max ratio {worst_r2:.4f}; q in {qs[:3]}..{qs[-2:]}")

# ---------------- B ----------------
print("== B: Step 4 CRT split on a complete period")
def P_fun(n, b, w, d, th, a, g):
    bw = b ** w; val = 1
    for j, (tj, aj, gj) in enumerate(zip(th, a, g)):
        p = j + 2; X = n ** p; z = X % bw
        val *= gj[z] * e(-tj * z) * e(tj * X) * e(Fr(aj * (X // bw), 2 ** d))
    return val
maxdiff = 0.0; cnt = 0
for (b, w, d, q) in [(10, 1, 2, 3), (10, 1, 3, 9), (10, 2, 2, 3), (10, 1, 4, 7), (14, 1, 3, 13), (22, 1, 2, 21), (10, 2, 3, 9)]:
    bw = b ** w
    for trial in range(2):
        while True:
            U2, U3 = random.randrange(q), random.randrange(q)
            if gcd(gcd(U2, U3), q) == 1: break
        th = (Fr(U2, q), Fr(U3, q))
        while True:
            a = (random.randrange(2 ** d), random.randrange(2 ** d))
            if a[0] % 2 or a[1] % 2: break
        g = [[e(random.random()) for _ in range(bw)] for _ in range(2)]
        c = random.randrange(b - 1)
        p0 = q * bw * 2 ** d
        Ec = sum(P_fun(c + (b - 1) * m, b, w, d, th, a, g) for m in range(p0)) / p0
        Ecop = sum(e(th[0] * (c + (b - 1) * m) ** 2 + th[1] * (c + (b - 1) * m) ** 3) for m in range(q)) / q
        # E2 = average over n mod b^w 2^d of P_2(n) = P(n) / P_1(n)
        E2 = 0
        for n in range(bw * 2 ** d):
            E2 += P_fun(n, b, w, d, th, a, g) / e(th[0] * n * n + th[1] * n ** 3)
        E2 /= bw * 2 ** d
        maxdiff = max(maxdiff, abs(Ec - Ecop * E2)); cnt += 1
report("E_c(P) = E_c^cop * E_2 (exact up to rounding)", maxdiff < 1e-9, f"{cnt} cases, max |diff| {maxdiff:.2e}")

# ---------------- C ----------------
print("== C: Step 2 l-sum identity (theta != 0, offsets) and Lemma 1 vs direct DFT")
maxdiff = 0.0; cnt = 0
for (b, w, d, q) in [(10, 1, 3, 3), (10, 2, 2, 7), (14, 1, 2, 3), (10, 2, 4, 9), (22, 1, 3, 5)]:
    bw = b ** w; L = (6, 9)
    D = (b ** L[0], b ** L[1])
    for trial in range(3):
        th = (Fr(random.randrange(q), q), Fr(random.randrange(q), q))
        a = (random.randrange(2 ** d), random.randrange(2 ** d))
        lam = tuple(random.uniform(-50, 50) for _ in range(2))  # real offsets lambda_j
        g = [[e(random.random()) for _ in range(bw)] for _ in range(2)]
        for n in [random.randrange(10 ** 2, 10 ** 3) for _ in range(3)]:
            lhs = 1
            for j in range(2):
                p = j + 2; X = n ** p
                u = float(th[j]) + a[j] / 2 ** d / bw + lam[j] / D[j]
                tot = 0
                for l in range(bw):
                    t = u + l / bw
                    beta = sum(g[j][z] * e(-t * z) for z in range(bw)) / bw
                    tot += beta * e(Fr(X) * (th[j] + Fr(l, bw) + Fr(a[j], 2 ** d * bw))) * e(lam[j] * X / D[j])
                lhs *= tot
            rhs = 1
            for j in range(2):
                p = j + 2; X = n ** p; z = X % bw
                rhs *= g[j][z] * e(-th[j] * z) * e(th[j] * X) * e(Fr(a[j] * (X // bw), 2 ** d)) * e(lam[j] * (X - z) / D[j])
            maxdiff = max(maxdiff, abs(lhs - rhs)); cnt += 1
report("sum_l Bot(t) e(t2 n^2 + t3 n^3) = P(n) prod e(lam_j (n^j - z_j)/D_j)", maxdiff < 1e-8, f"{cnt} cases, max |diff| {maxdiff:.2e}")
# Lemma 1 on one word of 4 digits, b = 10: direct DFT of the digit product vs product of atoms and core transform
b = 10; Lw = 4; Dw = b ** Lw
masks = [[e(random.random()) for _ in range(b)] for _ in range(Lw)]
def phi(f, x): return sum(f[z] * e(-x * z) for z in range(b)) / b
maxd = 0
for k in [1, 7, 123, 4999, 7777]:
    t = Fr(k, Dw)
    direct = 0
    for X in range(Dw):
        v = 1; Y = X
        for i in range(Lw): v *= masks[i][Y % b]; Y //= b
        direct += v * e(-t * X)
    direct /= Dw
    prod = 1
    for i in range(Lw): prod *= phi(masks[i], t * b ** i)
    maxd = max(maxd, abs(direct - prod))
report("Lemma 1: DFT of a digit product = product of atoms phi(b^i t)", maxd < 1e-9, f"max |diff| {maxd:.2e}")

# ---------------- D ----------------
print("== D: Lemma 13 fibre/spacing by enumeration")
def frac_mod1(x): return x - (x.numerator // x.denominator)
def thetas(Q, b):
    out = []
    for q in range(Q, 2 * Q):
        if gcd(q, b) != 1: continue
        for u2 in range(q):
            for u3 in range(q):
                if gcd(gcd(u2, u3), q) == 1: out.append((Fr(u2, q), Fr(u3, q)))
    return out
for b in [10, 14]:
    w = 1
    ok_cells = ok_theta = ok_fib = True; col_mut = 0; ncase = 0
    for Q in [1, 2, 4]:
        TH = thetas(Q, b)
        for d in range(0, 5):
            m = 0
            while b ** m < 8 * Q * Q * 2 ** d: m += 1
            mm = 0
            while b ** mm < Q * Q * 2 ** d: mm += 1   # mutant: 8 -> 1
            for j0 in range(0, 4):
                ys = {}
                for th in TH:
                    for a2 in range(2 ** d):
                        for a3 in range(2 ** d):
                            x = tuple(frac_mod1(b ** w * th[j] + Fr((a2, a3)[j], 2 ** d)) for j in range(2))
                            y = tuple(frac_mod1(b ** j0 * xj) for xj in x)
                            ys.setdefault(y, []).append((th, (a2, a3)))
                ncase += 1
                cells = {}
                for y, lst in ys.items():
                    if len(set(t for t, _ in lst)) != 1: ok_theta = False
                    if len(lst) != 4 ** min(j0, d): ok_fib = False
                    cell = tuple(int(yj * b ** m) for yj in y)
                    if cell in cells: ok_cells = False
                    cells[cell] = 1
                cm = {}
                for y in ys:
                    cell = tuple(int(yj * b ** mm) for yj in y)
                    cm[cell] = cm.get(cell, 0) + 1
                col_mut += sum(v - 1 for v in cm.values())
    report(f"b={b}: each b^-m cell holds <= 1 point y (b^m >= 8Q^2 2^d)", ok_cells, f"{ncase} (Q,d,j0) cases")
    report(f"b={b}: y determines theta", ok_theta)
    report(f"b={b}: fibres over all a mod 2^d have size 4^min(j0,d)", ok_fib)
    print(f"INFO b={b}: mutant b^m >= Q^2 2^d: {col_mut} cell collisions in total (spacing constant matters)")

# ---------------- E ----------------
print("== E: Lemma 13 sum vs its bound (phased masks, small sizes)")
def phi_ph(beta, x, b):
    y = beta - x; s = math.sin(math.pi * y)
    if abs(s) < 1e-15: return 1.0
    return abs(math.sin(math.pi * b * y) / (b * s))
worst = 0
for b in [10, 14]:
    w = 1
    for (Q, d, G) in [(1, 2, 7), (2, 1, 7), (1, 3, 9), (2, 2, 9)]:
        m = 0
        while b ** m < 8 * Q * Q * 2 ** d: m += 1
        if m > (G - w) / 2: continue
        betas = [[random.random() for _ in range(G)] for _ in range(2)]
        tot = 0.0
        for th in thetas(Q, b):
            for a2 in range(2 ** d):
                for a3 in range(2 ** d):
                    val = 1.0
                    for j in range(2):
                        xj = float(frac_mod1(b ** w * th[j] + Fr((a2, a3)[j], 2 ** d)))
                        for i in range(w, G): val *= phi_ph(betas[j][i], (b ** (i - w) * xj) % 1.0, b)
                    tot += val
        bound = math.exp(2 * math.sqrt(2) * G / b) * (4 + math.log(b)) ** (2 * m)
        worst = max(worst, tot / bound)
        print(f"INFO b={b} Q={Q} d={d} G={G} m={m}: sum L = {tot:.3f}, bound {bound:.1f}")
report("Lemma 13 sum <= e^(2sqrt2 G/b)(4+ln b)^(2m) (r0 = 0)", worst <= 1, f"max ratio {worst:.4f}")

# ---------------- F ----------------
print("== F: Lemma 11")
def phi_gen(f, x):
    b = len(f); return abs(sum(f[z] * e(-x * z) for z in range(b)) / b)
worst_ph = worst_gen = 0
for b in [10, 14, 22]:
    for _ in range(300):
        beta = random.random(); x = random.random()
        f = [e(beta * z) for z in range(b)]
        s = phi_gen(f, x) + phi_gen(f, x + 0.5)
        worst_ph = max(worst_ph, s / (1 + math.sqrt(2) / b))
        g = [e(random.random()) * random.random() ** 0.2 for z in range(b)]
        worst_gen = max(worst_gen, (phi_gen(g, x) + phi_gen(g, x + 0.5)) / math.sqrt(2))
report("two-lift sum <= 1 + sqrt2/b (phased)", worst_ph <= 1 + 1e-12, f"max ratio {worst_ph:.5f}")
report("two-lift sum <= sqrt2 (|f| <= 1)", worst_gen <= 1 + 1e-12, f"max ratio {worst_gen:.5f}")
b = 10; u = [(1 + 1j * (-1) ** z) / math.sqrt(2) for z in range(b)]
print(f"INFO mutant: non-phased unimodular f(z) = (1 + i(-1)^z)/sqrt2 gives |phi(0)| + |phi(1/2)| = {phi_gen(u, 0) + phi_gen(u, 0.5):.6f} = sqrt2 > 1 + sqrt2/b = {1 + math.sqrt(2) / b:.4f}")
# lift sum over a fibre
worst = 0
for b in [10, 14]:
    for d in [3, 5]:
        for j in [2, 4, 6]:
            u0 = Fr(random.randrange(1, 7), 7)
            masks = [[e(random.random() * z) if random.random() < 0.7 else e(random.random()) for z in range(b)] for _ in range(j)]
            # classify and c-product
            fib = {}
            for a in range(2 ** d):
                x = u0 + Fr(a, 2 ** d)
                y = frac_mod1(b ** j * x)
                val = 1.0
                for i in range(j): val *= phi_gen(masks[i], float(frac_mod1(b ** i * x)))
                fib[y] = fib.get(y, 0) + val
            cprod = 2 ** (min(j, d) / 2)
            worst = max(worst, max(fib.values()) / cprod)
report("lift sum <= prod_(i<min(j,d)) c (generic c = sqrt2)", worst <= 1 + 1e-12, f"max ratio {worst:.4f}")

# ---------------- G ----------------
print("== G: Lemma 12 sigma for phased masks")
def sigma_ph(beta, b, K=40):
    tot = 0.0
    for c in range(b):
        best = 0.0
        for s in range(K + 1):
            best = max(best, phi_ph(beta, (c + s / K) / b, b))
        # also the point of the interval nearest beta
        lo, hi = c / b, (c + 1) / b
        y = min(max(beta, lo), hi); best = max(best, phi_ph(beta, y, b))
        tot += best
    return tot
worst = 0
for b in [10, 14, 22, 34, 38, 58, 118, 202, 502, 1006]:
    for _ in range(12 if b < 200 else 3):
        beta = random.random()
        worst = max(worst, sigma_ph(beta, b) / (4 + math.log(b)))
report("sigma(phased) <= 4 + ln b (sampled sup, 40 points/interval + nearest point)", worst <= 1, f"max ratio {worst:.4f}")
def sigma_gen(f, K=40):
    b = len(f); return sum(max(phi_gen(f, (c + s / K) / b) for s in range(K + 1)) for c in range(b))
b = 58; chirp = [e(z * z / (2 * b)) for z in range(b)]
print(f"INFO mutant: chirp mask e(z^2/2b) at b={b}: sigma ~ {sigma_gen(chirp):.2f} vs 4 + ln b = {4 + math.log(b):.2f}")

# ---------------- H ----------------
print("== H: Step 5 Dirichlet average")
def dist(x): return abs(x - round(x))
worst = 0
for (Bv, M) in [(1, 4), (3, 8), (10, 22), (40, 100), (200, 1000), (1000, 10000), (5, 1000)]:
    N = 2 * Bv + 1
    if 2 * Bv + 2 > M: continue
    for s in range(400):
        y0 = random.random()
        av = sum(min(N, 1 / (2 * max(dist(y0 - z / M), 1e-300))) for z in range(M)) / M
        worst = max(worst, av / (3 + math.log(2 * Bv + 2)))
    # adversarial: y0 on a grid point and half-way
    for y0 in [0.0, 0.5 / M, 0.25 / M]:
        av = sum(min(N, 1 / (2 * max(dist(y0 - z / M), 1e-300))) for z in range(M)) / M
        worst = max(worst, av / (3 + math.log(2 * Bv + 2)))
report("avg_z min(2B+1, 1/(2||y - z/M||)) <= 3 + ln(2B+2)", worst <= 1, f"max ratio {worst:.4f}")
worst = 0
for _ in range(2000):
    Bv = random.randrange(1, 60); s = random.random(); y = random.random()
    lams = [k + s for k in range(-Bv - 1, Bv + 2) if abs(k + s) <= Bv]
    val = abs(sum(e(l * y) for l in lams))
    worst = max(worst, val / min(2 * Bv + 1, 1 / (2 * max(dist(y), 1e-300))))
report("|sum over a translate of Z in [-B,B] of e(lam y)| <= min(2B+1, 1/(2||y||))", worst <= 1 + 1e-9, f"max ratio {worst:.4f}")

# ---------------- I ----------------
print("== I: Lemma 3, points of Theta near x")
for (b, H) in [(10, 30), (14, 40)]:
    TH = sorted(set(Fr(u, q) for q in range(1, H + 1) if gcd(q, b) == 1 for u in range(q) if gcd(u, q) == 1))
    mind = min(min(TH[i + 1] - TH[i] for i in range(len(TH) - 1)), 1 - TH[-1] + TH[0])
    ok = mind >= Fr(1, H * H)
    worstcnt = 0
    for _ in range(3000):
        x = random.random(); r = 1 / (2 * H * H)
        cnt = sum(1 for t in TH if dist(x - float(t)) < r)
        worstcnt = max(worstcnt, cnt)
    report(f"b={b} H={H}: |Theta| <= H^2, min spacing >= 1/H^2, <= 1 point within 1/(2H^2)", ok and worstcnt <= 1 and len(TH) <= H * H,
           f"|Theta|={len(TH)}, min spacing {float(mind):.2e} vs {1/H/H:.2e}, max count {worstcnt}")

# ---------------- J ----------------
print("== J: Part 5(a), gamma_3(F)")
ok = True
for F in range(0, 19):
    M = 2 ** F
    g = sum(cmath.exp(-2j * math.pi * ((n ** 3 % M) / M)) for n in range(M)) / M
    pred = 2 ** (-F / 3) if F % 3 == 0 else (2 ** (-(F + 1) / 3) if F % 3 == 2 else 0.0)
    if abs(abs(g) - pred) > 1e-9: ok = False; print("  mismatch F", F, abs(g), pred)
report("|gamma_3(F)| = 2^(-F/3), 0, 2^(-(F+1)/3) for F = 0,1,2 mod 3 (F <= 18, direct)", ok)

# ---------------- K ----------------
print("== K: Lemma 10(a) at larger w, d (random sample) and the floor identity")
okf = True
for b in [10, 14]:
    for w in [1, 2, 3]:
        bw = b ** w
        for _ in range(300):
            t = random.randrange(bw); m = random.randrange(10 ** 4)
            n = t + bw * m
            okf &= (n * n // bw == t * t // bw + 2 * t * m + bw * m * m)
            okf &= (n ** 3 // bw == t ** 3 // bw + 3 * t * t * m + 3 * t * bw * m * m + bw * bw * m ** 3)
report("floor identities of Lemma 10(a)", okf)
worst = 0; worst_exp = {0.25: 0, 1 / 3: 0, 0.5: 0}
for b in [10, 14]:
    for w in [1, 2, 3]:
        bw = b ** w
        for d in range(2 * w + 1, 2 * w + 8):
            if d > 12: continue
            M = 2 ** d
            for _ in range(60):
                while True:
                    a2, a3 = random.randrange(M), random.randrange(M)
                    if a2 % 2 or a3 % 2: break
                t = random.randrange(bw)
                A = a3 * bw * bw; C = (a2 + 3 * a3 * t) * bw; E = 2 * a2 * t + 3 * a3 * t * t
                s = abs(sum(cmath.exp(2j * math.pi * (((A * mm ** 3 + C * mm * mm + E * mm) % M) / M)) for mm in range(M))) / M
                worst = max(worst, s / (2.2 * 2 ** (-(d - 2 * w) / 4)))
                for ex in worst_exp: worst_exp[ex] = max(worst_exp[ex], s * 2 ** ((d - 2 * w) * ex))
report("|E_m| <= 2.2 * 2^(-(d-2w)/4), w = 1..3, d to 12 (sample)", worst <= 1, f"max ratio {worst:.4f}")
print("INFO sup |E_m| 2^((d-2w) e) for e = 1/4, 1/3, 1/2: " + ", ".join(f"{k:.3f}: {v:.3f}" for k, v in worst_exp.items()))
print(f"TOTAL FAILS: {fails}")
