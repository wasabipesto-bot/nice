#!/usr/bin/env python3
"""F12C referee: exact re-derivation of every scale inequality of BLUEPRINT-F12C §3-§6, written
independently of ledger_check.py.  Integers only (Fractions where a ratio is reported).
Each check is the inequality a proving leg must establish, in the form of the Lean statement,
at Λ = 2^24 (the smallest Λ that `Large` allows) and at larger Λ; monotonicity in Λ is argued
in REFEREE.md where needed (each left side is c·Λ^k with k below the right side's exponent)."""
from fractions import Fraction as F
import random, sys

fails = []
count = 0
def chk(name, ok):
    global count
    count += 1
    if not ok:
        fails.append(name)
        print("FAIL", name)

def log2f(x):  # float log2 of a big int, for reporting only
    return x.bit_length() - 1 + (x >> max(0, x.bit_length() - 53)) / (1 << min(52, x.bit_length() - 1)) - 1 if x > 0 else float('-inf')

# ---------------- §3 the scale ----------------
E0 = 5592406
chk("3e >= 2^24 at e0", 3 * E0 >= 2 ** 24)
chk("3(e0-1) < 2^24 (e0 is the least such e)", 3 * (E0 - 1) < 2 ** 24)
chk("dyadic base 25*670000 < 2^24", 25 * 670000 < 2 ** 24)
chk("dyadic step: 670000 <= 2^24", 670000 <= 2 ** 24)
chk("capacity limit: 25*671088 < 2^24 and 25*671089 >= 2^24", 25 * 671088 < 2 ** 24 <= 25 * 671089)
# fall-back at e = 8e6: Λ >= 24e6, j = floor(log2 Λ) >= 24
chk("fallback j=24: 25*950000 <= 24e6-1", 25 * 950000 <= 24_000_000 - 1)
chk("fallback j=25: 26*950000 < 2^25", 26 * 950000 < 2 ** 25)
chk("fallback step 950000 <= 2^25", 950000 <= 2 ** 25)
# LL(m) for m >= 10^e: 10^e >= 2^(3e), so floor(log2 m) >= 3e and LL >= 3e+1 (Lean has 3e <= LL)
chk("10 >= 2^3", 10 >= 8)

CAP = 670000

def rows(L):
    """every scale inequality of the design at Λ = L; returns list of (name, lhs, rhs) with lhs <= rhs required,
    plus the exponent of Λ used (must be <= CAP)."""
    R = []
    # ---- short case ----
    A_s = 7744 * L ** 2
    A1_s = 48 * L * A_s
    R.append(("short: hbig of sh_rel 4*121^2*A1^7 <= L^28", 4 * 121 ** 2 * A1_s ** 7, L ** 28, 28))
    R.append(("short: 64Λ²·121 = 7744Λ² (density)", 64 * L ** 2 * 121, A_s, 0))
    rel = 32 * 121 * A_s ** 3
    K_s = 7744 ** 4 * L ** 6
    R.append(("short: 2*32*121*A^3 <= K (2|τ|<=K, q<=K)", 2 * rel, K_s, 0))
    W_s = 1024 * L ** 2 + 3
    chk("short: W = 3 + 64Λ²(6+10)", W_s == 3 + 64 * L ** 2 * 16)
    G_s = 242
    Th_s = L ** 36
    R.append(("short: hΘ 2^72 G² K W^10 <= Λ^36", 2 ** 72 * G_s ** 2 * K_s * W_s ** 10, Th_s, 36))
    R.append(("short: hfine 4G²(48Λ·32Θ)^7 <= Λ^263", 4 * G_s ** 2 * (48 * L * 32 * Th_s) ** 7, L ** 263, 263))
    R.append(("short: hadd 2^63 G^4 Θ^9 <= Λ^328", 2 ** 63 * G_s ** 4 * Th_s ** 9, L ** 328, 328))
    R.append(("short: 592Θ <= m (hRc)", 592 * Th_s, L ** 37, 37))
    R.append(("short: 16Λ^36 >= 15", 15, 16 * L ** 36, 0))
    # ---- long case ----
    S = 16 * L ** 36
    R.append(("long: lg_w_large S*Λ <= Λ^38 <= m", S * L, L ** 38, 38))
    G2 = 1024 * L ** 72
    R.append(("long: G2 = (2S)^2", (2 * S) ** 2, G2, 0))
    R.append(("long: 2S < m (lg_not_dvd)", 2 * S + 1, L ** 37, 37))
    R.append(("long: 12S <= m (N3 >= b/(2S))", 12 * S, L ** 37, 37))
    A2 = 40960 * L ** 38
    R.append(("long: 64Λ²·20·2S <= A2 (density)", 64 * L ** 2 * 20 * 2 * S, A2, 0))
    A1 = 48 * L * A2
    R.append(("long: end forcing hbig 4G2²A1^7 <= Λ^425", 4 * G2 ** 2 * A1 ** 7, L ** 425, 425))
    qi = 32 * G2 * A2 ** 3
    R.append(("long: q_i,τ_i 32·G2·A2³ <= Λ^189", qi, L ** 189, 0))
    Q = L ** 378
    R.append(("long: q1q2 <= Λ^378", (L ** 189) ** 2, Q, 0))
    G3 = 35 * L ** 1134
    R.append(("long: |V²(27U-8V)| <= 35Λ^1134", Q ** 2 * (27 * Q + 8 * Q), G3, 0))
    R.append(("long: middle forcing hbig 4G3²A1^7 <= Λ^2548", 4 * G3 ** 2 * A1 ** 7, L ** 2548, 2548))
    r3 = 32 * G3 * A2 ** 3
    R.append(("long: r3,K3 <= Λ^1251", r3, L ** 1251, 0))
    t = L; q = Q; r = L ** 1251; K = L ** 1251; U = Q; V = Q
    Dv = (3 * q * r) ** 2 * V
    R.append(("long: (3qr)²V <= 9t^3636", Dv, 9 * t ** 3636, 0))
    R.append(("long: 3r(3qr)VU <= 9t^3636", 3 * r * 3 * q * r * V * U, 9 * t ** 3636, 0))
    C = q * K + 2 * r * V
    R.append(("long: q(qK+2rV)² <= 9t^3636", q * C ** 2, 9 * t ** 3636, 0))
    R.append(("long: 3qrV(qK+2rV) <= 9t^3636", 3 * q * r * V * C, 9 * t ** 3636, 0))
    R.append(("long: 3r(3qr)VV <= 9t^3636", 3 * r * 3 * q * r * V * V, 9 * t ** 3636, 0))
    Dm = 9 * L ** 3636
    R.append(("long: lg_inQS G2·D < m", G2 * Dm + 1, L ** 3709, 3709))
    Eb = 64 * Dm
    R.append(("long: |E| = 64·9Λ^3636 <= Λ^3637", Eb, L ** 3637, 0))
    W_l = L ** 3639
    R.append(("long: 3 + 64Λ²(6+10D) <= Λ^3639", 3 + 64 * L ** 2 * (6 + 10 * Dm), W_l, 0))
    G_l = K_l = L ** 3637
    R.append(("long: D <= K", Dm, K_l, 0))
    Th_l = L ** 47304
    R.append(("long: hΘ 2^72 G²K W^10 <= Λ^47304", 2 ** 72 * G_l ** 2 * K_l * W_l ** 10, Th_l, 0))
    R.append(("long: hRc 120Θ <= m", 120 * Th_l, L ** 47305, 47305))
    R.append(("long: hfine 4G²(48Λ·32Θ)^7 <= Λ^338413", 4 * G_l ** 2 * (48 * L * 32 * Th_l) ** 7, L ** 338413, 338413))
    R.append(("long: hadd 2^63 G^4 Θ^9 <= Λ^440287", 2 ** 63 * G_l ** 4 * Th_l ** 9, L ** 440287, 440287))
    return R

tight = {}
for L in [2 ** 24, 2 ** 24 + 1, 24_000_000, 2 ** 25]:
    big = L > 2 ** 25  # the huge rows are cheap anyway at these sizes
    for name, lhs, rhs, ex in rows(L):
        chk(f"{name} @Λ={L}", lhs <= rhs)
        chk(f"capacity {name}", ex <= CAP)
        if L == 2 ** 24 and rhs > 0:
            # ratio lhs/rhs, reported in log2 (exact compare done above)
            tight[name] = (lhs.bit_length() - rhs.bit_length())
print("largest exponent used:", max(ex for _, _, _, ex in rows(2 ** 24)))

# exact ratio of the tight row at Λ = 2^24
L = 2 ** 24
lhs = 2 ** 72 * 242 ** 2 * (7744 ** 4 * L ** 6) * (1024 * L ** 2 + 3) ** 10
rhs = L ** 36
ratio = F(lhs, rhs)
print("short hΘ ratio at 2^24: %.6f" % float(ratio))
# the leg's suggested route: 1024Λ²+3 <= 1025Λ², then 2^72·242²·7744⁴·1025^10 <= (2^24)^10
chk("route: 1024Λ²+3 <= 1025Λ²", 1024 * L ** 2 + 3 <= 1025 * L ** 2)
c = 2 ** 72 * 242 ** 2 * 7744 ** 4 * 1025 ** 10
print("route constant / (2^24)^10 = %.6f" % (c / 2 ** 240))
chk("route: 2^72·242²·7744⁴·1025^10 <= (2^24)^10", c <= (2 ** 24) ** 10)
# monotone: lhs/rhs = 2^72·242²·7744⁴·(1024+3/Λ²)^10 / Λ^10, decreasing in Λ
# smallest Λ for which the row holds (binary search on exact integers)
lo, hi = 2, 2 ** 24
f = lambda L: 2 ** 72 * 242 ** 2 * (7744 ** 4 * L ** 6) * (1024 * L ** 2 + 3) ** 10 <= L ** 36
while lo < hi:
    mid = (lo + hi) // 2
    if f(mid): hi = mid
    else: lo = mid + 1
print("short hΘ holds from Λ =", lo, "= 2^%.4f" % (lo.bit_length() - 1 + (lo / 2 ** (lo.bit_length() - 1) - 1)))

# ---------------- §5 BinP arithmetic ----------------
random.seed(12345)
for it in range(3000):
    W = random.randint(2, 10 ** 6)
    G = random.randint(1, 10 ** 6)
    K = random.randint(1, 10 ** 12)
    Th = 2 ** 72 * G ** 2 * K * W ** 10 + random.choice([0, 1, random.randint(0, 10 ** 9)])
    m = 2 ** 63 * G ** 4 * Th ** 9  # hadd at equality (the worst case)
    Rf = 16 * G * (32 * Th) ** 2
    Pf = 16 * G * (32 * Th) ** 3
    Rc = 16 * G * (1024 * W) ** 2
    Pc = 16 * G * (1024 * W) ** 3
    chk("Rc = 2^24 G W²", Rc == 2 ** 24 * G * W ** 2)
    chk("4 Pf Rf³ = 2^63 G^4 Θ^9", 4 * Pf * Rf ** 3 == 2 ** 63 * G ** 4 * Th ** 9)
    chk("triple bound < m+1", 4 * Pf * Rf ** 3 < m + 1)
    chk("uniqueness |p r'| + |p' r| < m+1", Pf * Rc + Pc * Rf < m + 1)
    chk("32W <= Θ", 32 * W <= Th)
    chk("K <= Θ", K <= Th)
    chk("1024W <= 32Θ", 1024 * W <= 32 * Th)
    chk("relation size 160 K G (32Θ)^3 < m", 160 * K * G * (32 * Th) ** 3 < m)
    chk("coarse relation size not needed; coarse residue 32 G² (1024W)^3 < m", 32 * G ** 2 * (1024 * W) ** 3 < m)
    # freq_lf internal sizes for A = 32Θ, A1 = 48Λ·32Θ (Λ>=1): 64A^3 <= 4G²A1^7, 32G²A^3 < 4G²A1^7
    A = 32 * Th
    A1 = 48 * A
    chk("64A³ <= 4G²A1^7", 64 * A ** 3 <= 4 * G ** 2 * A1 ** 7)
    chk("32G²A³ < 4G²A1^7", 32 * G ** 2 * A ** 3 < 4 * G ** 2 * A1 ** 7)
    chk("2A1^3+1 <= m^3 (bin coefficient)", 2 * A1 ** 3 + 1 <= (4 * G ** 2 * A1 ** 7) ** 3)
    # (i): (2·32W)²(1+2W)²(W+2)²W <= Θ
    chk("(i)", (64 * W) ** 2 * (1 + 2 * W) ** 2 * (W + 2) ** 2 * W <= Th)
    # (ii): (12·Rc·32W)²·16KW·(W+2)²W < Θ
    lhs2 = (12 * Rc * 32 * W) ** 2 * 16 * K * W * (W + 2) ** 2 * W
    chk("(ii) identity 9·2^66 G²K W^8 (W+2)²", lhs2 == 9 * 2 ** 66 * G ** 2 * K * W ** 8 * (W + 2) ** 2)
    chk("(ii) strict", lhs2 < Th)
# W = 2 edge (the smallest W allowed)
for G in [1, 2, 242]:
    for K in [1, 7]:
        W = 2
        Th = 2 ** 72 * G ** 2 * K * W ** 10
        chk("(ii) at W=2", (12 * 2 ** 24 * G * W ** 2 * 32 * W) ** 2 * 16 * K * W * (W + 2) ** 2 * W < Th)

# ---------------- §4 tightening algebra (exact rationals) ----------------
for it in range(20000):
    A = random.randint(1, 50)
    G = random.randint(1, 30)
    g = random.randint(1, G)
    m = random.randint(64 * A ** 3, 64 * A ** 3 + 10 ** 6)
    b = m + 1
    # (T1) b <= 2A|S| and Weyl |S| <= m/(4A) + 16A² cannot both hold when 64A³ <= m
    Smax = F(m, 4 * A) + 16 * A ** 2
    chk("T1 + Weyl(4A) contradict when 64A³<=m", not (b <= 2 * A * Smax))
    # |p| <= A r from |c|·2|p|·m <= r·b and b <= 2A·m·|c|: worst |c| = b/(2Am)
    r = g * random.randint(1, 16 * A ** 2 - 1)
    c = F(b, 2 * A * m)
    pmax = F(r * b, 2 * m) / c  # largest |p| allowed by |c|·2|p|m <= r b
    chk("|p| <= A r", pmax <= A * r)
    chk("A r <= 16 G A³", A * r <= 16 * G * A ** 3)
    # |e0| < 2 A r from |S||e0| <= r m and b <= 2A|S|
    Smin = F(b, 2 * A)
    e0max = F(r * m) / Smin
    chk("|e0| < 2Ar", e0max < 2 * A * r)
    chk("2Ar <= 32GA³ (strict r<16GA²)", 2 * A * r < 32 * G * A ** 3)
    # fq_align at (G', A') = (32GA³, 1): heG |e0| <= G'; hpG |p| <= 2G'; hKbig 5 K G' < m  <=> 160KGA³ < m
    chk("fq_align hpG", 16 * G * A ** 3 <= 2 * (32 * G * A ** 3))

# ---------------- fq_lift_exact / fq_residue / d1 on small exact data ----------------
from math import gcd
for m in range(2, 41):
    for X in range(-m, m + 1):
        g = gcd(X, m)
        for h in range(-(m + 1) // 2, (m + 1) // 2 + 1):
            if h == 0 or 2 * abs(h) > m + 1:
                continue
            for j in range(-3, 4):
                nu = h + j * (m + 1)
                chk("nu != 0", nu != 0)
                ds = [d for d in range(1, 2 * m + 2) if (d * nu * X) % m == 0]
                d1 = ds[0]
                # fq_lift_exact for every admissible d (statement quantifies over all d)
                for d in ds[:3]:
                    num = g * d * nu
                    chk("m | gcd·d·ν", num % m == 0)
                    p = num // m
                    chk("p != 0", p != 0)
                    # fq_residue with P = |p|, G = g, when 2·g·|p| < m
                    if 2 * g * abs(p) < m:
                        x = (2 * p * X) % m
                        chk("m ∤ 2pX", x != 0)
                        e0 = x if 2 * x <= m else x - m
                        chk("2|e0| <= m", 2 * abs(e0) <= m and e0 != 0 and (2 * p * X - e0) % m == 0)

print("checks:", count, "failures:", len(fails))
sys.exit(1 if fails else 0)
