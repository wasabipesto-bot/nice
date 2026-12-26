# Referee B, PR 178: exact tests of the finite-form steps (own code, standard library only).
import random, math
from fractions import Fraction as Fr
from decimal import Decimal, getcontext
getcontext().prec = 80
R = random.Random(178)

def frac(x):  # fractional part of a Fraction
    return x - (x.numerator // x.denominator)

def dist(x):  # distance to nearest integer, Fraction
    f = frac(x); return min(f, 1 - f)

# 1. Curvature identity (§6): a=z(t), b'=z(t+x), c=z(t+y), d'=z(t+x+y), W0 z^2 = j + t.
#    Claim: (b'+c-a-d') W0^2 (a+b')(c+d')(a+c)(b'+d') = x y (a+b'+c+d').
worst = Decimal(0)
for _ in range(20000):
    W0 = Decimal(R.randint(2, 10**6)); j = Decimal(R.randint(0, 10**6)); t = Decimal(R.random())
    x = Decimal(R.random()) * (Decimal(10) ** -R.randint(0, 8)); y = Decimal(R.random()) * (Decimal(10) ** -R.randint(0, 8))
    z = lambda s: ((j + s) / W0).sqrt()
    a, bp, c, dp = z(t), z(t + x), z(t + y), z(t + x + y)
    lhs = (bp + c - a - dp) * W0 * W0 * (a + bp) * (c + dp) * (a + c) * (bp + dp)
    rhs = x * y * (a + bp + c + dp)
    if rhs != 0:
        worst = max(worst, abs(lhs - rhs) / rhs)
print("1 curvature identity: max relative error over 20000 random cases (80-digit decimals):", "%.3e" % worst)

# 2. Block expansion (§4): t from digits (high first), m(t) = lQ + sum_i b^i ((2c_i t_i + w_i) mod b).
#    Mixed difference over X,X',Y,Y' of p*m(t)*t must equal (7) = p b^(i0-i1) (U(X)-U(X'))(Y-Y')/D modulo 1.
bad = 0; cases = 0
for _ in range(3000):
    b = R.choice([8, 9, 10, 12, 13, 14, 16, 17, 18, 20, 24, 25]); G = R.randint(6, 14)  # G digits on the grid
    ell = R.randint(1, 3); i0 = R.randint(0, G - 2 * ell); i1 = R.randint(i0 + ell, G - ell)
    c = [R.randrange(b) for _ in range(G)]; w = [R.randrange(-3 * b, 3 * b) for _ in range(G)]
    l = R.randint(-5, 5); p = R.randint(1, 7); tail = Fr(R.randrange(10**6), 10**6)
    base = [R.randrange(b) for _ in range(G)]
    D = b ** ell
    def build(X, Y):
        dg = base[:]
        for s in range(ell):
            dg[i0 + s] = (X // b ** (ell - 1 - s)) % b
            dg[i1 + s] = (Y // b ** (ell - 1 - s)) % b
        t = sum(Fr(dg[i], b ** (i + 1)) for i in range(G)) + tail / b ** G
        m = l * b ** G + sum(b ** i * ((2 * c[i] * dg[i] + w[i]) % b) for i in range(G))
        U = sum(b ** s * ((2 * c[i0 + s] * dg[i0 + s] + w[i0 + s]) % b) for s in range(ell))
        return t, m, U
    X, X2, Y, Y2 = (R.randrange(D) for _ in range(4))
    f = lambda X_, Y_: (lambda tm: p * tm[1] * tm[0])(build(X_, Y_))
    delta = f(X, Y) - f(X2, Y) - f(X, Y2) + f(X2, Y2)
    U1 = build(X, Y)[2]; U2 = build(X2, Y)[2]
    seven = Fr(p * (U1 - U2) * (Y - Y2), D) / b ** (i1 - i0)
    cases += 1
    if frac(delta - seven) != 0: bad += 1
print("2 block expansion: cases", cases, "where mixed difference != (7) mod 1:", bad)

# 3. Linear recurrence LS (9) as used in §3: hits of ||g n + beta|| <= Delta on an interval of P integers
#    with density delta  =>  some v <= O(1/delta) has ||v g|| <= O(Delta/(delta P)).  Report the worst ratio
#    min_{v<=4/delta} ||v g|| * delta * P / Delta over random and planted near-rational g.
worst9 = 0.0; tested = 0
for _ in range(400):
    P = R.randint(2000, 6000); Delta = Fr(1, R.randint(20, 400)); n0 = R.randint(0, 10**9)
    if R.random() < 0.5:
        q = R.randint(1, 12); a = R.randint(0, q - 1); eps = Fr(R.randint(-10**6, 10**6), 10**6) * Delta / P * R.choice([1, 3, 10])
        g = Fr(a, q) + eps
    else:
        g = Fr(R.randint(0, 10**12), 10**12)
    beta = Fr(R.randint(0, 10**6), 10**6)
    hits = sum(1 for n in range(n0, n0 + P) if dist(g * n + beta) <= Delta)
    delta = hits / P
    if delta < 4 * float(Delta) or hits < 10:
        continue  # the lemma needs density well above the tolerance
    tested += 1
    V = int(4 / delta) + 1
    best = min(dist(v * g) for v in range(1, V + 1))
    worst9 = max(worst9, float(best) * delta * P / float(Delta))
print("3 linear recurrence (9): cases with density >= 4*Delta:", tested, " worst min_v ||v g||*delta*P/Delta:", round(worst9, 3))

# 4. Integrality step: v*gamma = a + A/N  =>  v*gamma*n = A n/N mod 1 for integers n (and NOT for non-integers).
okI = all(frac(Fr(7, 1) * n + Fr(123, 10**9) * n - Fr(123, 10**9) * n) == 0 for n in range(1, 200))
print("4 integrality: trivial identity holds:", okI)

# 5. Discrete spacing (§3): t(n) = W0 (n/N)^2 - j; consecutive spacing >= 2 W0/(b N) for n >= N/b, and
#    subcells of length 1/(Q*ceil(T^0.3)) contain many samples when the spacing is below it (checked at toy sizes).
for (b, L, k) in [(10, 40, 2), (12, 60, 3), (16, 80, 4)]:
    N = b ** L; T = b ** k; Q = N // T ** 8 if L > 8 * k else None
    W0 = 3 * (b - 1) * T * int(round(T ** 0.05)) or 1
    mins = None
    for _ in range(2000):
        n = R.randint(N // b, N - 2)
        sp = Fr(W0 * ((n + 1) ** 2 - n ** 2), N * N)
        mins = sp if mins is None or sp < mins else mins
    print("5 spacing b=%d L=%d k=%d: min spacing*bN/(2W0) = %.4f (>=1 claimed)" % (b, L, k, float(mins * b * N / (2 * W0))))

# 6. Case 2 size inequalities, exact in exponents (log base b), at both ends of |A| in (T^3, Q T^1.2], with the
#    explicit constants: |z''| in [1/(4 W0^2), b^3/(4 W0^2)], W0 = 3 d h, d = (b-1)T, h in [T^(1/20)/b, T^(1/20)],
#    p in [1, b]; ell = floor(k/50), D = b^ell.  Report the smallest k (b = 1000) from which all hold.
def case2_ok(b, k, logA, p=None):
    lb = math.log(b); T = k  # work in log_b
    ell = k // 50; i0 = math.floor(0.30 * k); i1 = math.floor(logA - 2.35 * k)
    if i1 - i0 < ell: return False, "blocks"
    # W0 bounds in log_b
    W0lo = math.log(3 * (b - 1), b) + k + k / 20 - 1; W0hi = math.log(3 * (b - 1), b) + k + k / 20
    zpp_lo = -math.log(4, b) - 2 * W0hi; zpp_hi = 3 - math.log(4, b) - 2 * W0lo
    low = logA + zpp_lo - i0 - i1 + 0 - 2 * ell   # |X-X'||Y-Y'| >= 1, divided by D^2
    high = logA + zpp_hi - i0 - i1                 # |X-X'||Y-Y'| < D^2
    seven = math.log(b, b) + ell + (i0 - i1)       # p <= b
    tol = math.log(4, b) - 0.13 * k
    lowv = b ** low - b ** seven; highv = b ** high + b ** seven
    return (lowv > b ** tol and highv < 1 - b ** tol), (round(low, 2), round(high, 2), round(seven, 2), round(tol, 2))
def case1_ok(b, k, logA):
    ell = k // 50; W0lo = math.log(3 * (b - 1), b) + k + k / 20 - 1
    zpp_hi = 3 - math.log(4, b) - 2 * W0lo
    sm = logA + zpp_hi - (8 * k + ell)
    return b ** sm + 4 * b ** (-0.13 * k) < b ** (-2 * ell)
b = 1000
for k in [50, 100, 150, 200, 300, 500, 1000]:
    L = 1000 * k + 5; okall = True; worstinfo = None
    for frac_ in [0.0, 0.001, 0.5, 0.999, 1.0]:
        lo = 3 * k + 1e-9; hi = (L - 8 * k) + 1.2 * k
        logA = lo + frac_ * (hi - lo)
        ok, info = case2_ok(b, k, logA)
        ok = ok and (math.floor(logA - 2.35 * k) + k // 50 <= L - 8 * k)
        if not ok: okall = False; worstinfo = (frac_, info)
    c1 = case1_ok(b, k, 3 * k)
    print("6 b=%d k=%d: case 2 inequalities at both ends and between: %s %s ; case 1 at |A|=T^3: %s" % (b, k, okall, worstinfo or "", c1))

# 7. Carry centre (§2): s = (z + t + delta) mod b  =>  c s^2 - c z^2 = 2c(t+delta) z + c(t+delta)^2  (mod b),
#    for every base 2..40, every unit or non-unit c, all digits z, t and carries delta in {0,1}.
badc = 0; nc = 0
for b in range(2, 41):
    for c in range(b):
        for z in range(b):
            for t in range(b):
                for de in (0, 1):
                    s = (z + t + de) % b; nc += 1
                    if (c * s * s - c * z * z - 2 * c * (t + de) * z - c * (t + de) ** 2) % b: badc += 1
print("7 carry centre identity: cases", nc, "failures", badc)

# 8. Preimages (§4 case 1): for c a unit mod b, t -> (2ct + w) mod b has at most gcd(2, b) preimages; for non-units more.
worst_unit = {}; 
for b in range(2, 61):
    m = 0
    for c in range(1, b):
        if math.gcd(c, b) != 1: continue
        for w in range(b):
            cnt = {}
            for t in range(b): cnt[(2 * c * t + w) % b] = cnt.get((2 * c * t + w) % b, 0) + 1
            m = max(m, max(cnt.values()))
    if m != math.gcd(2, b): worst_unit[b] = m
print("8 preimage bound gcd(2,b) for units, bases 2..60: exceptions", worst_unit if worst_unit else "none")

# 9. Box inequality: (E f)^4 <= E f(X,Y) f(X',Y) f(X,Y') f(X',Y') for f >= 0 on [0,D)^2 (random and 0/1 f).
viol = 0
for _ in range(500):
    D = R.randint(1, 9); f = [[(R.random() if R.random() < 0.5 else float(R.random() < 0.3)) for _ in range(D)] for _ in range(D)]
    m1 = sum(map(sum, f)) / D / D
    m4 = sum(f[x][y] * f[x2][y] * f[x][y2] * f[x2][y2] for x in range(D) for x2 in range(D) for y in range(D) for y2 in range(D)) / D ** 4
    if m1 ** 4 > m4 + 1e-12: viol += 1
print("9 box inequality: violations in 500 random f:", viol)

# 10. Mutants: each must FAIL (a nonzero failure count means the test can see that error).
# M1: (7) without the factor b^(i0-i1).
m1 = 0
for _ in range(300):
    b = R.choice([10, 12, 13]); G = 10; ell = 2; i0 = R.randint(0, 3); i1 = R.randint(i0 + ell + 1, G - ell)
    c = [R.randrange(1, b) for _ in range(G)]; w = [R.randrange(b) for _ in range(G)]; base = [R.randrange(b) for _ in range(G)]; D = b ** ell
    def bt(X, Y):
        dg = base[:]
        for s in range(ell):
            dg[i0 + s] = (X // b ** (ell - 1 - s)) % b; dg[i1 + s] = (Y // b ** (ell - 1 - s)) % b
        t = sum(Fr(dg[i], b ** (i + 1)) for i in range(G))
        m = sum(b ** i * ((2 * c[i] * dg[i] + w[i]) % b) for i in range(G))
        U = sum(b ** s * ((2 * c[i0 + s] * dg[i0 + s] + w[i0 + s]) % b) for s in range(ell))
        return t * m, U
    X, X2, Y, Y2 = (R.randrange(D) for _ in range(4))
    dl = bt(X, Y)[0] - bt(X2, Y)[0] - bt(X, Y2)[0] + bt(X2, Y2)[0]
    wrong = Fr((bt(X, Y)[1] - bt(X2, Y)[1]) * (Y - Y2), D)
    if frac(dl - wrong) != 0: m1 += 1
print("M1 mutant (7) without b^(i0-i1): failures", m1, "of 300 (must be > 0)")
# M2: curvature identity with W0 in place of W0^2.
m2 = 0
for _ in range(300):
    W0 = Decimal(R.randint(2, 10**6)); j = Decimal(R.randint(0, 10**6)); t = Decimal(R.random()); x = Decimal(R.random()); y = Decimal(R.random())
    z = lambda s: ((j + s) / W0).sqrt(); a, bp, c, dp = z(t), z(t + x), z(t + y), z(t + x + y)
    if abs((bp + c - a - dp) * W0 * (a + bp) * (c + dp) * (a + c) * (bp + dp) - x * y * (a + bp + c + dp)) > Decimal(10) ** -30 * x * y: m2 += 1
print("M2 mutant curvature with W0 not W0^2: failures", m2, "of 300 (must be > 0)")
# M3: carry centre without the incoming carry delta.
m3 = 0
for b in range(2, 30):
    for cc in range(1, b):
        for zz in range(b):
            for tt in range(b):
                s = (zz + tt + 1) % b
                if (cc * s * s - cc * zz * zz - 2 * cc * tt * zz - cc * tt * tt) % b: m3 += 1
print("M3 mutant centre without delta: failures", m3, "(must be > 0)")
