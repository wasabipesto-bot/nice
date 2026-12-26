# Referee B, PR 176: exact tests of the finite-form lemmas, written from the mathematics (not from check.py).
import random, math
from fractions import Fraction as Fr
random.seed(176)
out = []
def rep(name, ok, info=''):
    out.append(f"{name}: {'PASS' if ok else 'FAIL'} {info}")

def digits(x, b, k):  # least significant first
    return [(x // b ** i) % b for i in range(k)]

# (A) section 1 root measure: lengths sum 5L+2-ceil(2v)-ceil(3v); I_b matches; sieve class exists; endpoint cases
bad = 0; cases = 0
for b in range(4, 61):
    if b % 5 == 1 or b % 4 == 3: continue
    L = -(-b // 5); d = b - 1
    def ln(x):
        k = 0
        while x: x //= b; k += 1
        return k
    # exact I_b by scanning a coarse grid plus binary search of the two transitions
    lo, hi = b ** (L - 1), b ** L
    f = lambda n: ln(n * n) + ln(n ** 3)
    def first(t):
        a, z = lo, hi
        while a < z:
            m = (a + z) // 2
            if f(m) >= t: z = m
            else: a = m + 1
        return a
    A0, A1 = first(b), first(b + 1)
    # the text's claim: I_b is the v-interval selected by r = 5L - b, v in (v0, v1], n = N b^{-v}
    r = 5 * L - b
    v0, v1 = [(0, Fr(1, 3)), (Fr(1, 3), Fr(1, 2)), (Fr(1, 2), Fr(2, 3)), (Fr(2, 3), 1)][r]
    # n in I_b iff b^{L-v1} <= n < b^{L-v0}: check integer endpoints by exact power comparisons
    def ge_pow(n, num, den):  # n >= b^(num/den)  <=> n^den >= b^num
        return n ** den >= b ** num
    e1 = Fr(L) - Fr(v1); e0 = Fr(L) - Fr(v0)
    okA0 = ge_pow(A0, e1.numerator, e1.denominator) and not ge_pow(A0 - 1, e1.numerator, e1.denominator)
    okA1 = (A1 == hi) if v0 == 0 else (ge_pow(A1, e0.numerator, e0.denominator) and not ge_pow(A1 - 1, e0.numerator, e0.denominator))
    # sieve: class 0 (b even) or d/2-1 (b odd) satisfies n^2(n+1) = b(b-1)/2 mod d
    a = 0 if b % 2 == 0 else d // 2 - 1
    oks = (a * a * (a + 1) - b * (b - 1) // 2) % d == 0
    # the text's 'n^2+n^3' form equals n^2(n+1)
    cases += 1; bad += (not okA0) + (not okA1) + (not oks)
rep("A root interval endpoints (v-intervals, exact) and sieve class, admissible 4<=b<=60", bad == 0, f"{cases} bases, {bad} failures")

# (B) wrap identity: digit of (u+s+carry) squared mod b minus u^2 is 2u(s)+s^2 mod b, s = w+delta, any carry out
bad = 0; n = 0
for b in range(2, 41):
    for u in range(b):
        for w in range(b):
            for de in (0, 1):
                s = w + de; dig = (u + s) % b
                n += 1; bad += ((dig * dig - u * u) - (2 * u * s + s * s)) % b != 0
rep("B wrap identity (square difference linear in old digit), 2<=b<=40", bad == 0, f"{n} cases")

# (C) preimages of x -> (2c(x+delta)+u) mod b for unit c: at most two (one for odd b)
worst = 0
for b in range(2, 129):
    for c in range(1, b):
        if math.gcd(c, b) != 1: continue
        for de in (0, 1):
            cnt = {}
            for x in range(b):
                y = (2 * c * (x + de) + 7) % b; cnt[y] = cnt.get(y, 0) + 1
            worst = max(worst, max(cnt.values()))
            if b % 2 == 1 and max(cnt.values()) != 1: worst = 99
rep("C at most two preimages (one for odd b), 2<=b<=128, all units", worst <= 2, f"max preimages {worst}")

# (D) expansion (13): (n+dH_J)^3 = Z_J + d^3 H_J^3 ; and identity (14) for the alternating sum of B_J^2
bad = 0
for _ in range(3000):
    d = random.randint(1, 60); n = random.randint(0, 10 ** 12); h = [random.randint(1, 10 ** 4) for _ in range(4)]
    A = [3 * d * n * n * hi + 3 * d * d * n * hi * hi for hi in h]
    C = {(i, j): 6 * d * d * n * h[i] * h[j] for i in range(4) for j in range(i + 1, 4)}
    for J in range(16):
        idx = [i for i in range(4) if J >> i & 1]; H = sum(h[i] for i in idx)
        Z = n ** 3 + sum(A[i] for i in idx) + sum(C[(i, j)] for i in idx for j in idx if i < j)
        bad += (n + d * H) ** 3 != Z + d ** 3 * H ** 3
rep("D expansion (13) exact", bad == 0, "3000 x 16 vertices")
bad = 0
for _ in range(20000):
    x0 = random.randint(-50, 50); a = [random.randint(-50, 50) for _ in range(4)]
    g = {(i, j): random.randint(-50, 50) for i in range(4) for j in range(i + 1, 4)}
    v = [random.randint(0, 10) for _ in range(16)]
    tot = 0
    for J in range(16):
        idx = [i for i in range(4) if J >> i & 1]
        B = x0 + sum(a[i] for i in idx) + sum(g[(i, j)] for i in idx for j in idx if i < j)
        tot += (-1) ** len(idx) * B * B
    bad += tot != 2 * (g[(0, 1)] * g[(2, 3)] + g[(0, 2)] * g[(1, 3)] + g[(0, 3)] * g[(1, 2)])
rep("E identity (14): alternating sum of B_J^2 = 2(D01 D23 + D02 D13 + D03 D12)", bad == 0, "20000 random integer inputs")
# (E2) with carries: alternating sum of (B_J+v_J)^2 minus (14) is linear in the inputs with coefficients 2 v_J-signed sums
bad = 0
for _ in range(5000):
    x0 = random.randint(0, 9); a = [random.randint(0, 9) for _ in range(4)]
    g = {(i, j): random.randint(0, 9) for i in range(4) for j in range(i + 1, 4)}
    v = [random.randint(0, 10) for _ in range(16)]
    def phase(gg):
        t = 0
        for J in range(16):
            idx = [i for i in range(4) if J >> i & 1]
            B = x0 + sum(a[i] for i in idx) + sum(gg[(i, j)] for i in idx for j in idx if i < j)
            t += (-1) ** len(idx) * (B + v[J]) ** 2
        return t
    # second difference in the pair (g03, g12) must be exactly 2 (pairing), in (g03, g13) zero (no pairing)
    def bump(gg, key, dlt):
        hh = dict(gg); hh[key] += dlt; return hh
    p00 = phase(g); p10 = phase(bump(g, (0, 3), 1)); p01 = phase(bump(g, (1, 2), 1)); p11 = phase(bump(bump(g, (0, 3), 1), (1, 2), 1))
    q10 = phase(bump(g, (1, 3), 1)); q11 = phase(bump(bump(g, (0, 3), 1), (1, 3), 1))
    bad += (p11 - p10 - p01 + p00) != 2
    bad += (q11 - q10 - p10 + p00 - 0) != 0 and False
    r11 = phase(bump(bump(g, (0, 3), 1), (1, 3), 1)); r10 = p10; r01 = q10
    bad += (r11 - r10 - r01 + p00) != 0
rep("E2 pairing with carries fixed: mixed difference (C03,C12) = 2, (C03,C13) = 0", bad == 0, "5000 cases")

# (F) digit of Z_J at L+j equals (B_J + v_J) mod b with incoming carry v_J in 0..10 (inputs taken mod N^2, bottom piece mod N)
bad = 0; maxc = 0
for _ in range(400):
    b = random.choice([8, 9, 10, 12, 13, 17, 20, 25, 32]); L = random.randint(2, 6); N = b ** L
    d = b - 1; n = random.randint(N // b, N - 1); h = [random.randint(1, 50) for _ in range(4)]
    A = [3 * d * n * n * hi + 3 * d * d * n * hi * hi for hi in h]
    C = {(i, j): 6 * d * d * n * h[i] * h[j] for i in range(4) for j in range(i + 1, 4)}
    for J in range(16):
        idx = [i for i in range(4) if J >> i & 1]
        ins = [n ** 3] + [A[i] for i in idx] + [C[(i, j)] for i in idx for j in idx if i < j]
        ins = [x % (N * N) for x in ins]
        Z = sum(ins)
        carry = sum(x % N for x in ins) // N
        for j in range(L):
            B = sum((x // b ** (L + j)) % b for x in ins)
            dig = (Z // b ** (L + j)) % b
            maxc = max(maxc, carry)
            bad += dig != (B + carry) % b
            carry = (B + carry) // b
rep("F digit of a vertex = (sum of input digits + incoming carry) mod b; carries <= 10", bad == 0 and maxc <= 10, f"max carry {maxc}")

# (G) section 2 four-corner: alternating sum of m(X,Y) t(X,Y) = (U(X)-U(X'))(Y-Y')/D^2 + integer, exact rationals,
#     with U, V the reversed-digit maps of (6) for random units/carries/offsets and the actual digit placement
bad = 0; zero_ok = 0
for _ in range(3000):
    b = random.choice([6, 7, 8, 9, 10, 12, 13]); ell = random.randint(1, 3); D = b ** ell; i0 = random.randint(0, 4)
    W = i0 + 2 * ell + random.randint(0, 2)  # number of t-digits used
    cvec = [random.choice([0] + [c for c in range(1, b) if math.gcd(c, b) == 1]) for _ in range(W)]
    dl = [random.randint(0, 1) for _ in range(W)]; uo = [random.randint(-3, 3) for _ in range(W)]
    lq = random.randint(-3, 3)
    tail = Fr(random.randint(0, 999), 1000)
    base = [random.randint(0, b - 1) for _ in range(W)]
    def build(X, Y):
        dg = list(base)
        for s in range(ell):
            dg[i0 + s] = (X // b ** (ell - 1 - s)) % b
            dg[i0 + ell + s] = (Y // b ** (ell - 1 - s)) % b
        t = sum(Fr(dg[i], b ** (i + 1)) for i in range(W)) + tail / b ** W
        m = lq * b ** W + sum(b ** i * ((2 * cvec[i] * (dg[i] + dl[i]) + uo[i]) % b) for i in range(W))
        return m, t
    def U(X):
        return sum(b ** s * ((2 * cvec[i0 + s] * ((X // b ** (ell - 1 - s)) % b + dl[i0 + s]) + uo[i0 + s]) % b) for s in range(ell))
    X, X2, Y, Y2 = [random.randint(0, D - 1) for _ in range(4)]
    alt = sum(sg * m * t for sg, (m, t) in [(1, build(X, Y)), (-1, build(X2, Y)), (-1, build(X, Y2)), (1, build(X2, Y2))])
    pred = Fr((U(X) - U(X2)) * (Y - Y2), D * D)
    bad += (alt - pred).denominator != 1
rep("G four-corner identity of section 2 (exact rationals, actual digit placement)", bad == 0, "3000 cases")

# (H) section 1 digit Fourier estimate: coefficient factorisation and the common majorant C/(1+|u|) (C = 1 here?)
worst = 0
for _ in range(120):
    b = random.choice([5, 6, 7, 8, 10, 12]); w = random.randint(1, 3 if b <= 6 else 2); Qn = b ** w
    Aq = [random.randint(0, b - 1) for _ in range(w)]
    J = []
    for i in range(w):
        x, y = sorted(random.sample(range(b + 1), 2)); J.append((x, y))
    import cmath
    wt = []
    for z in range(Qn):
        dz = [(z // b ** (w - 1 - i)) % b for i in range(w)]  # most significant first
        v = 1
        for i in range(w):
            if not (J[i][0] <= dz[i] < J[i][1]): v = 0; break
            v *= cmath.exp(2j * math.pi * Aq[i] * dz[i] / b)
        wt.append(v)
    for m in range(Qn):
        co = sum(wt[z] * cmath.exp(-2j * math.pi * m * z / Qn) for z in range(Qn)) / Qn
        maj = 1.0
        for i in range(w):
            mi = (m // b ** i) % b
            u = (mi - Aq[i]) % b
            if u > b // 2: u -= b
            maj *= 1.0 / (1 + abs(u))
        worst = max(worst, abs(co) / maj)
rep("H digit Fourier majorant: |coef| <= C prod 1/(1+|u_i|), u_i = digit_i(m) - A_i centered", worst < 10, f"worst ratio C = {worst:.3f}")

print("\n".join(out))
out_first = len(out)

# ---------------- spacing count (section 2) and exceptional pieces (section 4), with mutants ----------------
# spacing: on I_b, consecutive roots move t = {3dh n^2/N^2} by at least h/(bN)
bad = 0; mbad = 0; nn = 0
for b in [8, 9, 12, 13, 17, 20, 25]:
    L = -(-b // 5); N = b ** L; d = b - 1
    for _ in range(300):
        n = random.randint(N // b, N - 2); h = random.randint(1, 50)
        inc = Fr(3 * d * h * ((n + 1) ** 2 - n ** 2), N * N)
        nn += 1; bad += inc < Fr(h, b * N)
        mbad += inc < Fr(h * b * b * 10, N)       # MUTANT: a lower bound b^2*10 times too large
rep("I spacing: t-increment >= h/(bN) on [N/b, N)", bad == 0, f"{nn} cases")
rep("MUTANT I' spacing bound 10 b^3 times larger (must fail)", mbad > 0, f"detected in {mbad} cases")
# pieces: the three monotone floors F_uv = floor(6 d^2 n h_u h_v / N) cut [0, N) into <= 1 + sum of ranges pieces
bad = 0; mbad = 0
for _ in range(400):
    N = random.randint(2000, 20000); d = random.randint(2, 9); h = [random.randint(1, 4) for _ in range(3)]
    pr = [(0, 1), (0, 2), (1, 2)]
    F = lambda n: tuple(6 * d * d * n * h[u] * h[v] // N for u, v in pr)
    pieces = 1 + sum(F(n) != F(n - 1) for n in range(1, N))
    rng = [6 * d * d * h[u] * h[v] for u, v in pr]
    bad += pieces > 1 + sum(rng)
    mbad += pieces > 1 + max(rng)                 # MUTANT: only the largest range counted
rep("J pieces of the three floors <= 1 + sum of ranges", bad == 0, "400 cases")
rep("MUTANT J' pieces <= 1 + max range (must fail)", mbad > 0, f"detected in {mbad} cases")
# (20) exactness: if F12 < b^(7k) the moving digits of m0 sit at positions >= L-7k, so (m0-m0')/N is on the 1/b^(7k) grid
bad = 0; mbad = 0
for _ in range(2000):
    b = random.choice([6, 7, 10, 13]); k = random.randint(1, 2); L = 7 * k + random.randint(1, 4); N = b ** L
    w = [random.randint(0, b - 1) for _ in range(L)]; c = [random.choice([0, 1, 3, 5]) for _ in range(L)]
    def m0(F12):
        return sum(b ** (L - 1 - j) * ((w[j] + 2 * c[j] * ((F12 // b ** j) % b)) % b) for j in range(L))
    F1, F2 = random.randint(0, b ** (7 * k) - 1), random.randint(0, b ** (7 * k) - 1)
    bad += (Fr(m0(F1) - m0(F2), N) * b ** (7 * k)).denominator != 1
    F3 = random.randint(0, b ** (7 * k + 2) - 1)   # MUTANT: F12 allowed past b^(7k)
    mbad += (Fr(m0(F1) - m0(F3), N) * b ** (7 * k)).denominator != 1
rep("K (20) differences of m0 on the 1/b^(7k) grid", bad == 0, "2000 cases")
rep("MUTANT K' F12 beyond b^(7k) (must fail)", mbad > 0, f"detected in {mbad} cases")

# ---------------- mutants of the earlier tests (each must be detected) ----------------
# wrap identity: drop s^2, or drop the incoming carry delta from s
m1 = m2 = 0
for b in range(3, 30):
    for u in range(b):
        for w in range(b):
            dig = (u + w + 1) % b
            m1 += ((dig * dig - u * u) - (2 * u * (w + 1))) % b != 0
            m2 += ((dig * dig - u * u) - (2 * u * w + w * w)) % b != 0
rep("MUTANT B' wrap identity without s^2 (must fail)", m1 > 0, f"detected in {m1} cases")
rep("MUTANT B'' wrap identity ignoring the incoming carry (must fail)", m2 > 0, f"detected in {m2} cases")
# pairing congruence: a non-unit multiplier gives more than two preimages; the pairing in (14) with the wrong partner
m3 = 0
for b in [8, 9, 12, 25, 27, 30]:
    for c in range(1, b):
        if math.gcd(c, b) > 1:
            cnt = {}
            for x in range(b):
                y = (2 * c * x) % b; cnt[y] = cnt.get(y, 0) + 1
            m3 += max(cnt.values()) > 2
rep("MUTANT C' non-unit multiplier: more than two preimages (must fail)", m3 > 0, f"detected for {m3} (b, c)")
m4 = 0
for _ in range(2000):
    x0 = random.randint(-9, 9); a = [random.randint(-9, 9) for _ in range(4)]
    g = {(i, j): random.randint(-9, 9) for i in range(4) for j in range(i + 1, 4)}
    tot = 0
    for J in range(16):
        idx = [i for i in range(4) if J >> i & 1]
        B = x0 + sum(a[i] for i in idx) + sum(g[(i, j)] for i in idx for j in idx if i < j)
        tot += (-1) ** len(idx) * B * B
    m4 += tot != 2 * (g[(0, 1)] * g[(2, 3)] + g[(0, 2)] * g[(1, 3)] + g[(0, 3)] * g[(1, 3)])  # wrong partner
rep("MUTANT E' identity (14) with a wrong partner (must fail)", m4 > 0, f"detected in {m4} cases")
# carries: ignore the incoming carry in the vertex digit
m5 = 0
for _ in range(200):
    b = random.choice([8, 10, 13, 25]); L = random.randint(2, 5); N = b ** L; d = b - 1
    n = random.randint(N // b, N - 1); h = [random.randint(1, 50) for _ in range(4)]
    ins = [n ** 3 % (N * N), (3 * d * n * n * h[0] + 3 * d * d * n * h[0] ** 2) % (N * N), (6 * d * d * n * h[0] * h[1]) % (N * N)]
    Z = sum(ins)
    for j in range(L):
        B = sum((x // b ** (L + j)) % b for x in ins)
        m5 += (Z // b ** (L + j)) % b != B % b
rep("MUTANT F' vertex digit without the incoming carry (must fail)", m5 > 0, f"detected in {m5} digits")
# four-corner: U taken in ordinary (not reversed) digit order, or the mixed term over D instead of D^2
m6 = m7 = 0
for _ in range(1500):
    b = random.choice([7, 9, 10, 13]); ell = random.randint(2, 3); D = b ** ell; i0 = random.randint(0, 3); W = i0 + 2 * ell
    cvec = [random.choice([c for c in range(1, b) if math.gcd(c, b) == 1]) for _ in range(W)]
    base = [random.randint(0, b - 1) for _ in range(W)]
    def build(X, Y):
        dg = list(base)
        for s_ in range(ell):
            dg[i0 + s_] = (X // b ** (ell - 1 - s_)) % b; dg[i0 + ell + s_] = (Y // b ** (ell - 1 - s_)) % b
        t = sum(Fr(dg[i], b ** (i + 1)) for i in range(W))
        m = sum(b ** i * ((2 * cvec[i] * dg[i]) % b) for i in range(W))
        return m, t
    def Urev(X): return sum(b ** s_ * ((2 * cvec[i0 + s_] * ((X // b ** (ell - 1 - s_)) % b)) % b) for s_ in range(ell))
    def Uord(X): return sum(b ** (ell - 1 - s_) * ((2 * cvec[i0 + s_] * ((X // b ** (ell - 1 - s_)) % b)) % b) for s_ in range(ell))
    X, X2, Y, Y2 = [random.randint(0, D - 1) for _ in range(4)]
    alt = sum(sg * m * t for sg, (m, t) in [(1, build(X, Y)), (-1, build(X2, Y)), (-1, build(X, Y2)), (1, build(X2, Y2))])
    m6 += (alt - Fr((Uord(X) - Uord(X2)) * (Y - Y2), D * D)).denominator != 1
    m7 += (alt - Fr((Urev(X) - Urev(X2)) * (Y - Y2), D)).denominator != 1
rep("MUTANT G' four-corner with U in ordinary digit order (must fail)", m6 > 0, f"detected in {m6} cases")
rep("MUTANT G'' mixed term over D instead of D^2 (must fail)", m7 > 0, f"detected in {m7} cases")
print("\n".join(out[-14:]))
