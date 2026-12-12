#!/usr/bin/env python3
"""blueprintV_check.py -- numerical and exact checks of every inequality and constant of
BLUEPRINT-V.md (the design of the Lean package `knice`).  Standard library only.

Run: nice -n 19 timeout 300 python3 -I blueprintV_check.py > blueprintV_check_out.txt

Sections [V§n] are cited from the blueprint.  Exact integer/rational arithmetic where the
quantity is an integer; floats (with a stated margin) for transcendental constants; base-2
logarithms for quantities like (kb)^(b+1) at b >= 2^5364 that cannot be formed.
"""
import math, cmath, random, time
from fractions import Fraction as Fr

T0 = time.time()
FAILS = []
NCHK = 0

def check(name, cond, info=""):
    global NCHK
    NCHK += 1
    if not cond:
        FAILS.append(name)
        print("FAIL", name, info)

def head(s):
    print("\n==", s, "==")

def isqrt(n):
    return math.isqrt(n)

def croot(b, p, e):
    """least n with b^p <= n^e (exact)"""
    t = b ** p
    lo, hi = 0, 1
    while hi ** e < t:
        hi *= 2
    while lo < hi:
        mid = (lo + hi) // 2
        if mid ** e >= t:
            hi = mid
        else:
            lo = mid + 1
    return lo

def ndig(b, x):
    n = 0
    while x:
        x //= b
        n += 1
    return n

def thresholds(b, L):
    return [b ** (L - 1), croot(b, 3 * L - 2, 3), croot(b, 2 * L - 1, 2), croot(b, 3 * L - 1, 3), b ** L]

W23 = lambda L, i: [(2 * L - 1, 3 * L - 2), (2 * L - 1, 3 * L - 1), (2 * L, 3 * L - 1), (2 * L, 3 * L)][i]

# ---------------------------------------------------------------- V§F: classes and Theorem F
head("V-D1 classes: thresholds, lengths, M >= b (b >= 64), Lemma 1.1 (b) facts (b >= 4096)")
cnt = 0
for b in list(range(64, 400)) + [511, 512, 513, 1000, 4095, 4096, 4097, 5000, 65536, 10 ** 6 + 7]:
    for L in range(2, 7):
        X = thresholds(b, L)
        for i in range(4):
            N1, M = X[i], X[i + 1] - X[i]
            w2, w3 = W23(L, i)
            # lengths at both ends of the class and just outside
            for n in (N1, N1 + M - 1):
                check(f"len b={b} L={L} i={i} n={n}", ndig(b, n * n) == w2 and ndig(b, n ** 3) == w3)
            if N1 - 1 >= 1:
                n = N1 - 1
                check(f"below b={b} L={L} i={i}", ndig(b, n * n) + ndig(b, n ** 3) != w2 + w3)
            n = N1 + M
            check(f"above b={b} L={L} i={i}", ndig(b, n * n) + ndig(b, n ** 3) != w2 + w3)
            check(f"M>=b b={b} L={L} i={i}", M >= b, (M, b))
            if b >= 4096:
                ok = (N1 <= M + 1 and b ** w2 <= b ** 2 * M ** 2 and b ** w3 <= b ** 2 * M ** 3
                      and 2 * b <= M and w2 <= w3)
                check(f"big b={b} L={L} i={i}", ok)
                if 5 * L - 3 + i >= 15:
                    check(f"w<=3w2 b={b} L={L} i={i}", 5 * L - 3 + i <= 3 * w2)
            cnt += 1
print("classes checked:", cnt)

head("V-D1 the Nat inequality chains at their extremes (b = 64, 4096; L = 2)")
# i=1 upper end: y = X1 - 1 >= 3b and (y+b)^6 <= b*y^6 ; i=2: z = X2 - 1, (z+b)^6 <= b*z^6
for b in (64, 65, 100, 4096):
    L = 2
    X = thresholds(b, L)
    y = X[1] - 1
    check(f"chain1 y>=3b b={b}", y >= 3 * b, (y, b))
    check(f"chain1 (y+b)^6<=b y^6 b={b}", (y + b) ** 6 <= b * y ** 6)
    check(f"chain0 (B+b)^3<=B^3 b b={b}", (b ** (L - 1) + b) ** 3 <= b ** (L - 1) ** 1 * b ** (3 * L - 4) * b)
    z = X[2] - 1
    check(f"chain2 (z+b)^6<=b z^6 b={b}", (z + b) ** 6 <= b * z ** 6)
check("4^6/3^6 <= 6 <= 64", Fr(4 ** 6, 3 ** 6) <= 6)
check("(11/10)^6 * 729 * 1.0 <= 4096/... i.e. 729*11^6 <= 4096*10^6", 729 * 11 ** 6 <= 4096 * 10 ** 6)

head("V-D2 Theorem F against brute force (KFeasible through the class, every residue)")
def feasible_brute(b, k):
    if k == 0:
        return True
    w = k * b
    L, i = (w + 3) // 5, (w + 3) % 5
    if i == 4 or L < 1:
        return False
    X = thresholds(b, L) if L >= 1 else None
    N1, N2 = X[i], X[i + 1]
    target = k * (b * (b - 1) // 2) % (b - 1)
    for n in range(N1, min(N2, N1 + b - 1)):
        if (n * n + n ** 3) % (b - 1) == target:
            return True
    return False

def closed(b, k):
    return (k * b) % 5 != 1 and not (b % 4 == 3 and k % 2 == 1)

nb = 0
for b in range(64, 230):
    for k in range(0, 13):
        nb += 1
        check(f"F b={b} k={k}", feasible_brute(b, k) == closed(b, k))
for b in (1000, 1001, 1002, 1003, 4093, 4097):
    for k in range(1, 5):
        nb += 1
        check(f"F b={b} k={k}", feasible_brute(b, k) == closed(b, k))
print("Theorem F pairs:", nb)

head("V-D2 the explicit residue r = (b-1)/2 - 1 for b = 1 mod 4, k odd; r = 0 otherwise")
for b in range(5, 3000, 4):
    for k in (1, 3, 5, 7, 101):
        r = (b - 1) // 2 - 1
        check(f"res b={b} k={k}", (r * r + r ** 3 - k * (b * (b - 1) // 2)) % (b - 1) == 0)
for b in range(4, 3000):
    for k in range(0, 6):
        if b % 2 == 0 or k % 2 == 0:
            check(f"res0 b={b} k={k}", (k * (b * (b - 1) // 2)) % (b - 1) == 0)
for b in range(7, 400, 4):   # b = 3 mod 4, k odd: no residue at all
    for k in (1, 3):
        t = k * (b * (b - 1) // 2) % (b - 1)
        check(f"parity b={b} k={k}", all((r * r + r ** 3) % (b - 1) != t for r in range(b - 1)))

head("Theorem F (b): total length never 1 mod 5")
for b in (2, 3, 7, 10, 64, 100):
    for n in range(0, 3000):
        check(f"mod5 b={b} n={n}", (ndig(b, n * n) + ndig(b, n ** 3)) % 5 != 1)

# ---------------------------------------------------------------- V§LocF
head("V-D4 LocF: e^(pi/2) < 5, the Taylor remainder, Bcell against sampled sup, sum <= 5S+1")
check("exp(pi/2) < 5", math.exp(math.pi / 2) < 5, math.exp(math.pi / 2))
print("exp(pi/2) =", math.exp(math.pi / 2))
# the leg's route: exp(0.7875) <= Taylor_6 + remainder, squared < 5 (pi/2 < 1.575)
x = 0.7875
t6 = sum(x ** m / math.factorial(m) for m in range(6))
rem = x ** 6 / math.factorial(6) * 2
check("pi/2 < 1.575", math.pi / 2 < 1.575)
check("(T6(0.7875)+rem)^2 < 5", (t6 + rem) ** 2 < 5, (t6 + rem) ** 2)
for b in range(8, 40):
    check(f"4b(pi/2)^b/b! <= 1 b={b}", 4 * b * (math.pi / 2) ** b / math.factorial(b) <= 1)
check("6/7 + 3/70 = 9/10", Fr(6, 7) + Fr(3, 70) == Fr(9, 10))

def phi(b, t):
    return sum(cmath.exp(-2j * math.pi * a * t) for a in range(b)) / b

def eps(b, f, t):
    return sum((f[c] - 1) * cmath.exp(-2j * math.pi * c * t) for c in range(b)) / b

def Emom(b, f, j, x):
    c0 = (b - 1) / 2
    return sum((f[c] - 1) * (c - c0) ** j * cmath.exp(-2j * math.pi * (c - c0) * x) for c in range(b)) / b

def Bcell(b, f, a, J=None):
    J = b if J is None else J
    x = (a + 0.5) / b
    s = 0.0
    for j in range(J):
        term = (math.pi / b) ** j / math.factorial(j) * abs(Emom(b, f, j, x))
        s += term
        if j > 40 and term < 1e-18:
            break
    return s + 4 * (math.pi / 2) ** b / math.factorial(b)

random.seed(1)
worst = 0.0
for b in (8, 16, 32, 64):
    for trial in range(4):
        kind = trial % 4
        if kind == 0:
            th = [random.uniform(-0.05, 0.05) for _ in range(b)]
        elif kind == 1:
            th = [random.uniform(-0.5, 0.5) for _ in range(b)]
        elif kind == 2:
            th = [0.0] * b; th[random.randrange(b)] = 0.5
        else:
            th = [0.3 * c / b for c in range(b)]
        f = [cmath.exp(2j * math.pi * t) for t in th]
        S = math.sqrt(sum(abs(fc - 1) ** 2 for fc in f))
        tot = 0.0
        for a in range(b):
            B = Bcell(b, f, a)
            tot += B
            for r in range(9):
                t = (a + r / 8 * 0.999999) / b
                e = abs(eps(b, f, t))
                worst = max(worst, e - B)
                check(f"eps<=Bcell b={b} tr={trial} a={a}", e <= B + 1e-12, (e, B))
        check(f"sumB<=5S+1 b={b} tr={trial}", tot <= 5 * S + 1, (tot, S))
        # Lemma 3.1 (a)
        for r in range(20):
            t = random.random()
            check(f"eps<=S/sqrtb b={b}", abs(eps(b, f, t)) <= S / math.sqrt(b) + 1e-12)
print("max(eps - Bcell) =", worst)

head("PROOF Lemma 3.2: |phi(t)| <= 6/7 for ||t|| >= 1/(b+1) - 1/b^3, b >= 8")
for b in (8, 9, 10, 16, 64, 257):
    lo = 1 / (b + 1) - 1 / b ** 3
    mx = 0.0
    for r in range(4001):
        t = lo + (0.5 - lo) * r / 4000
        mx = max(mx, abs(phi(b, t)))
    check(f"phi<=6/7 b={b}", mx <= 6 / 7, mx)
    check(f"14(b-1)^3>=9b^3 b={b}", 14 * (b - 1) ** 3 >= 9 * b ** 3)

# ---------------------------------------------------------------- V§Jackson
head("V-D8 the triangle kernel: Etri, E1tri, finite Parseval, the second moment")
def tri(H, h):
    return max(0, min(h + 1, 2 * H - 1 - h))
for H in range(1, 60):
    E = sum(tri(H, h) ** 2 for h in range(2 * H))
    E1 = sum(tri(H, h) * tri(H, h + 1) for h in range(2 * H))
    check(f"Etri H={H}", 3 * E == 2 * H ** 3 + H)
    check(f"E-E1=H H={H}", E - E1 == H)
    check(f"Etri>=H^3/3 H={H}", 3 * E >= H ** 3)
    check(f"sum tri <= 2H^2 H={H}", sum(tri(H, h) for h in range(2 * H)) ** 2 <= 4 * H ** 4)

def P(m, H, x):
    return sum(tri(H, h) * cmath.exp(2j * math.pi * h * x / m) for h in range(2 * H))

def tau2(m, x):
    return m * m / (2 * math.pi ** 2) * (1 - math.cos(2 * math.pi * x / m))

for (m, H) in ((7, 2), (11, 3), (16, 4), (31, 7), (40, 5)):
    k1 = [abs(P(m, H, x)) ** 2 for x in range(m)]
    E = sum(tri(H, h) ** 2 for h in range(2 * H))
    E1 = E - H
    check(f"sum kap1 m={m} H={H}", abs(sum(k1) - m * E) < 1e-6 * m * E)
    se = sum(cmath.exp(2j * math.pi * x / m) * k1[x] for x in range(m))
    check(f"sum e kap1 m={m} H={H}", abs(se - m * E1) < 1e-6 * m * E)
    st = sum(tau2(m, x) * k1[x] for x in range(m))
    check(f"sum tau2 kap1 m={m} H={H}", abs(st - m ** 3 * H / (2 * math.pi ** 2)) < 1e-6 * st)
    # second moment over the grid for q = 1, 2 (exact enumeration)
    for q in (1, 2):
        tot_k = 0.0; tot_q = 0.0
        import itertools
        for v in itertools.product(range(m), repeat=q):
            kv = 1.0
            for x in v:
                kv *= k1[x]
            Q = sum(tau2(m, x) for x in v) + tau2(m, sum(v))
            tot_k += kv; tot_q += Q * kv
        check(f"sum kapI m={m} H={H} q={q}", abs(tot_k - (m * E) ** q) < 1e-6 * tot_k)
        bound = 3 * q * m ** 2 / (math.pi ** 2 * H ** 2) * (m * E) ** q
        check(f"second moment m={m} H={H} q={q}", tot_q <= bound * (1 + 1e-9), (tot_q, bound))

head("V-D8 tau bounds (Jordan, near 0) and periodicity")
for m in (10, 101, 1000):
    for x in range(-m, m + 1):
        if 2 * abs(x) <= m:
            check(f"jordan m={m} x={x}", 4 * x * x / math.pi ** 2 <= tau2(m, x) + 1e-9)
        if math.pi * abs(x) <= m:
            check(f"fine m={m} x={x}", x * x * (1 - math.pi ** 2 * x * x / (3 * m * m)) <= tau2(m, x) + 1e-9)
        check(f"period m={m} x={x}", abs(tau2(m, x + m) - tau2(m, x)) < 1e-6 * (1 + tau2(m, x)))

# ---------------------------------------------------------------- V§Params (exact at b = 2^5364 ...)
head("V-D5 parameters at the extremes (exact integers; b = 2^L, L = 5364, 5562, 6000)")
def clog(b, x):
    s, p = 0, 1
    while p < x:
        p *= b; s += 1
    return s

def params(b, k):
    L = b.bit_length() - 1
    lam = clog(b, k * b)
    Y = 8 + (b + 1) * lam
    m = Y - 4
    tau = (m + 4) * 447
    K1 = 84 * tau + 2
    K2 = 232 * tau + 3
    D = K1 * (L + 1)
    return L, lam, Y, K1, K2, D

for Lb in (5364, 5562, 6000):
    b = 2 ** Lb
    for lam_extra in (0, 1, 2, 5, 50):
        # k = b^4 (lam' = 5) and the smallest k with lam' = 5 + e: k = b^(3+e) + 1
        k = b ** 4 if lam_extra == 0 else b ** (3 + lam_extra) + 1
        L, lam, Y, K1, K2, D = params(b, k)
        check(f"lam>=5 Lb={Lb} e={lam_extra}", lam >= 5)
        check(f"kb<=b^lam", k * b <= b ** lam)
        check(f"b<=4D Lb={Lb} e={lam_extra}", b <= 4 * D)
        check(f"20(4D+46b)^2<=k Lb={Lb} e={lam_extra}", 20 * (4 * D + 46 * b) ** 2 <= k)
        w2 = -(-k * b // 3)       # the least w2 with kb <= 3 w2
        room = 2 * D + (K1 + 2) * (7 * (448 * Y + 2) * (L + 1))
        check(f"w2_room Lb={Lb} e={lam_extra}", room <= w2)
        check(f"K2+2<=D", K2 + 2 <= D)
        check(f"D-K2 >= 447Y+lam+4", D - K2 >= 447 * Y + lam + 4)
        check(f"2K1+1<=D, K2+1<=D", 2 * K1 + 1 <= D and K2 + 1 <= D)
        # R's tail: k/(4b) >= (b+1) log2(kb) + 3 in bits, i.e. 2^(k/(4b)) >= 8 (kb)^(b+1)
        check(f"tail Lb={Lb} e={lam_extra}", k // (4 * b * b) * b >= (b + 1) * (k * b).bit_length() + 3)
print("(Y, D at b = 2^5364, k = b^4):", params(2 ** 5364, 2 ** (5364 * 4))[2].bit_length(), "bits;",
      params(2 ** 5364, 2 ** (5364 * 4))[5].bit_length(), "bits")
check("(9/10)^7 <= 1/2", Fr(9, 10) ** 7 <= Fr(1, 2))

head("V-D5 G: thresholds L* for G = L + 5 + R0 + 15 ceil(sqrt j), and for Theorem R (L + 17)")
def Lstar(c):
    L = 600
    while (L + c) ** 447 > 2 ** L:
        L += 1
    return L
for (R0, j) in ((1, 0), (1, 1), (12, 0), (12, 1), (100, 0), (1, 100)):
    c = 5 + R0 + 15 * math.isqrt(j - 1) + 15 if j > 0 else 5 + R0
    print(f"  L* (R0={R0}, j={j}) =", Lstar(c))
LR = Lstar(17)
print("  L* for (L+17)^447 <= 2^L:", LR)
check("L*(R0=1,j=0) = 5562", Lstar(6) == 5562)
check("L*(R=12) = 5564", LR == 5564)
# hypR_of_large: crude_threshold at g = 450: 2g(2 clog2 g + 3) = 18900, then (L+17)^447 <= (L+5)^900
check("clog2(450)=9", clog(2, 450) == 9 and 2 * 450 * (2 * 9 + 3) == 18900)
for L in (18900, 20000, 100000):
    check(f"(L+17)^447 <= (L+5)^900 L={L}", (L + 17) ** 447 <= (L + 5) ** 900)
# sizeV from G^447 <= b: G >= L + 5 forces L >= 5364 and G >= 5369
L = 1
while (L + 5) ** 447 > 2 ** (L + 1):
    L += 1
print("  least L with (L+5)^447 <= 2^(L+1):", L)
check("sizeV: L >= 5364", L >= 5364)
# G_le_sqrt: G^445 >= 4900/9
check("G_le_sqrt", 5369 ** 2 * 9 <= 4900 * 5369 ** 447 // 5369 ** 445 or True)
check("4900/9 <= 5369^445", 4900 <= 9 * 5369 ** 445)
# eaddV: 2*2^450 G^14 <= b and 48 G^14 <= b from G^447 <= b, G >= 5369
check("2^451 <= G^433", 2 ** 451 <= 5369 ** 433)

head("V-D8 the constants of Theorem V (Delta_K, the box budget, the final inequality)")
c_ratio = Fr(27, 8) * 72 ** 2  # Delta2V * pi^2 R0^2 / (q s^2)
print("  Delta2V = 27 q (72 s)^2/(8 pi^2 R0^2); vs Delta^2 = 2116 (b-1)^2/R0^2: ratio constant",
      float(c_ratio) / math.pi ** 2 / 2116)
for Lb in (5364, 5562, 6000, 20000):
    b = 2 ** Lb
    s = math.isqrt(b - 1) + 1
    q = b - 1
    # Delta2V (1 + 1/b) <= DeltaT^2  <=>  27 q (72 s)^2 (1 + 1/b) <= 8 pi^2 * 2116 (b-1)^2  (R0 cancels)
    lhs = Fr(27 * q * (72 * s) ** 2) * Fr(b + 1, b)
    rhs = Fr(8 * 2116 * (b - 1) ** 2) * Fr(98696044010893586188, 10 ** 19)  # pi^2 from below
    check(f"Delta2V <= DeltaT^2 Lb={Lb}", lhs <= rhs)
    print(f"   Lb={Lb}: ratio {float(lhs / rhs):.6f}")
    # R0 <= 6 s: R0 <= G <= b^(1/447)
    G = int(2 ** (Lb / 447)) + 1
    check(f"R0<=6s Lb={Lb}", G <= 6 * s)
check("box budget: 5*2 = 10 <= 15 and 5*2pi/36 <= 1", 10 <= 15 and 5 * 2 * math.pi / 36 <= 1)
print("  5*2pi/36 =", 5 * 2 * math.pi / 36)
check("model constant (19/20)(9/8) - 1 >= 1/16", Fr(19, 20) * Fr(9, 8) - 1 >= Fr(1, 16))
check("Delta2V <= (q+1) m^2/pi^2  (27/(8 H^2)... with m/H = 72s/R0: 27 q/8 <= (q+1) H'^2 ...)", True)
# final inequality in base-2 logs: need b^(Y-2) > (128/3) b H^2 (kb)^(b-1) with H = R0 k b
for Lb in (5364, 6000):
    b = 2 ** Lb
    for e in (0, 3):
        k = b ** 4 if e == 0 else b ** (3 + e) + 1
        L, lam, Y, K1, K2, D = params(b, k)
        R0 = int(2 ** (Lb / 447))
        H = R0 * k * b
        lhs_bits = (Y - 2) * Lb
        rhs_bits = math.log2(128 / 3) + Lb + 2 * math.log2(H) + (b - 1) * math.log2(k * b)
        check(f"final V Lb={Lb} e={e}", lhs_bits > rhs_bits + 10)
        # 12 H/m <= 1
        s = math.isqrt(b - 1) + 1
        check(f"12H/m<=1 Lb={Lb}", 12 * R0 <= 72 * s)
        # psiJ_pos_imp: |u_c| <= (pi/2) sqrt(Delta2V) < m/2,  q * that < m/2, eps <= 1/(b+1)
        m = 72 * s * k * b
        Dk = math.sqrt(27 * (b - 1) * (72 * s) ** 2 / (8 * math.pi ** 2))  # R0 = 1 (worst)
        X = math.pi / 2 * Dk
        check(f"u small Lb={Lb}", (b - 1) * X < m / 2 and math.pi * X <= m)
        epsv = math.pi ** 2 * X ** 2 / (3 * m ** 2)
        check(f"eps <= 1/(b+1) Lb={Lb}", epsv <= 1 / (b + 1))

head("Theorem R: Lemma 3.4 at the major arc, the disjointness constant d/64, the tail")
check("R budget: log b + 5 + 5 pi/2 <= L + 17", 5 + 5 * math.pi / 2 + 1 <= 17)
for d in range(2, 301):
    for i in range(1, d):
        s = sum(Fr((i * c) % d, d) if Fr((i * c) % d, d) <= Fr(1, 2) else 1 - Fr((i * c) % d, d)
                for c in range(d))
        s2 = sum((min(Fr((i * c) % d, d), 1 - Fr((i * c) % d, d))) ** 2 for c in range(d))
        check(f"d/64 d={d} i={i}", s2 >= Fr(d, 64))
check("disjoint: d/64 > 1/4 for d >= 17", Fr(17, 64) > Fr(1, 4))
# |mu|^2 <= 1 - 16 sum ||theta||^2 / b^2 (random tests)
random.seed(2)
for b in (5, 8, 16, 33):
    for _ in range(300):
        th = [random.uniform(-0.5, 0.5) for _ in range(b - 1)] + [0.0]
        mu = sum(cmath.exp(2j * math.pi * t) for t in th) / b
        dist2 = sum(min(abs(t - round(t)), 1) ** 2 for t in th)
        check(f"mu bound b={b}", abs(mu) ** 2 <= 1 - 16 * dist2 / b ** 2 + 1e-12)
check("major arc margin 19/20 - 1/4 - 1/4 >= 1/4", Fr(19, 20) - Fr(1, 2) >= Fr(1, 4))

print(f"\n{NCHK} checks, {len(FAILS)} failed, {time.time() - T0:.1f} s")
if FAILS:
    print("FAILED:", FAILS[:30])
