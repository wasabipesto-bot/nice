#!/usr/bin/env python3
"""XII-14 check.py -- tests of every step of PROOF.md (exact integer / rational arithmetic throughout).

  python3 -I check.py            > check.out      (parts A, B, C, E, F: a few seconds)
  python3 -I check.py data META OUT...            (part D: the KT-0 data against Lemma W; appended to check.out)

A  identities of Lemma W (exact rationals): the two displayed congruences and the closed form of G.
B  the digit function D(k) against the digits of (x/m)^3 (long division) and of -x^3/m^3 (b-adic), KT-W3.
C  Lemma W on exact digits, KT-W1: (i) every digit and every q <= 12 of small bases, (ii) constructed class
   digits with P >= P0(d), (iii) the edge 6|tau|q d^2 ~ m; (iv) negative control (hypothesis violated).
D  the KT-0 data: every listed digit-end against P + 4qd + 5 (K) / P + 4qd - 1 (J), KT-W2.
E  the constants and inequalities of Theorem U (H(1/10) < 56.66 at 50 digits; P0(d); the final inequality).
F  Proposition V (cofactors with no nice number at all) on small bases by brute force over n.
"""
import sys, random
from fractions import Fraction as Fr
from math import gcd, comb, isqrt
from decimal import Decimal, getcontext

random.seed(20261215)
FAIL = [0]
def ok(cond, msg):
    if not cond:
        FAIL[0] += 1
        print('   FAIL:', msg)

def is_prime(n):
    if n < 2: return False
    for p in (2, 3, 5, 7, 11, 13, 17, 19, 23, 29, 31, 37):
        if n % p == 0: return n == p
    d = n - 1; s = 0
    while d % 2 == 0: d //= 2; s += 1
    for a in (2, 3, 5, 7, 11, 13, 17, 19, 23, 29, 31, 37):
        x = pow(a, d, n)
        if x in (1, n - 1): continue
        for _ in range(s - 1):
            x = x * x % n
            if x == n - 1: break
        else: return False
    return True

def next_prime(n, cond=lambda p: True):
    while not (is_prime(n) and cond(n)): n += 1
    return n

def cres(a, n):
    a %= n
    return a - n if 2 * a > n else a

def C2(k): return k * (k - 1) // 2

def Ffun(X, m, k):
    """F(k) = X*C(k,2) + X*k/m + X/m^2, exact."""
    return X * C2(k) + Fr(X * k, m) + Fr(X, m * m)

def D(X, m, k):
    """cube digit at position k: floor(b*{F(k)/m}), b = m + 1."""
    m3 = m ** 3
    R = X * (1 + k * m + C2(k) * m * m) % m3
    return (m + 1) * R // m3

def wall_solutions(d, P, q, tau, zeta, lo, hi):
    """all k1 in [lo, hi] with P | tau*(2*k1 + 2*q*d - 1) + 2*zeta."""
    c = (-(2 * zeta + tau * (2 * q * d - 1))) % P
    k0 = c * pow(2 * tau, -1, P) % P
    k = k0 + ((lo - k0) // P) * P
    while k < lo: k += P
    out = []
    while k <= hi:
        out.append(k); k += P
    return out

def lemmaW_check(d, P, x, q, tau, ks):
    """returns (n_tested, n_pair1, n_pair2_only, n_fail) over the given solutions k1."""
    m = d * P; X = x ** 3
    n1 = n2 = nf = 0
    for k1 in ks:
        if D(X, m, k1) == D(X, m, k1 + 2 * q * d): n1 += 1
        elif D(X, m, k1 - q * d) == D(X, m, k1 + 3 * q * d): n2 += 1
        else: nf += 1
    return len(ks), n1, n2, nf

def hyp(d, P, q, tau):
    m = d * P
    return tau != 0 and P % 2 == 1 and q * d >= 4 and 6 * abs(tau) * q * d * d <= m

# ---------------------------------------------------------------- A
def partA():
    print('A. identities of Lemma W (exact rationals)')
    n = 0; nG = 0
    for _ in range(4000):
        d = random.randint(1, 40); P = next_prime(random.randint(5, 4000), lambda p: p % 2 == 1)
        m = d * P
        x = random.randint(1, m - 1); X = x ** 3
        q = random.randint(1, 30)
        tau = cres(q * X, m)
        if random.random() < 0.3: tau += m * random.randint(-2, 2)     # any representative
        zeta, rem = divmod(q * X - tau, m); assert rem == 0
        k = random.randint(-3 * m, 3 * m); i = random.randint(1, 4)
        E = tau * (2 * k + 2 * q * d * i - 1) + 2 * zeta
        diff = Ffun(X, m, k + 2 * q * d * i) - Ffun(X, m, k) - (d * i * E + Fr(2 * d * i * tau, m))
        ok(diff.denominator == 1 and diff.numerator % m == 0, 'A1 shift identity')
        n += 1
        if tau % P != 0:
            k1 = wall_solutions(d, P, q, tau, zeta, k, k + P - 1)[0]
            E1 = tau * (2 * k1 + 2 * q * d - 1) + 2 * zeta
            ok(E1 % P == 0, 'A2 solution'); t = E1 // P
            sh = Ffun(X, m, k1 + 2 * q * d) - Ffun(X, m, k1) - Fr(2 * d * tau, m)
            ok(sh.denominator == 1 and sh.numerator % m == 0, 'A2 pair 1')
            sh = Ffun(X, m, k1 + 3 * q * d) - Ffun(X, m, k1 - q * d) - Fr(4 * d * tau, m)
            ok(sh.denominator == 1 and sh.numerator % m == 0, 'A2 pair 2')
            w = 2 * k1 - q * d - 1
            G = Ffun(X, m, k1) - Ffun(X, m, k1 - q * d)
            ok(G == Fr(m * (zeta * d * w + t), 2) - Fr(3 * tau * q * d * d, 2) + Fr(d * tau, m), 'A3 closed form of G')
            # (b/m) G = half-integer + rho
            rho = -Fr(d * tau, m) * (Fr(3 * q * d, 2) - Fr(m + 1, m))
            v = Fr(m + 1, m) * G - rho
            ok((2 * v).denominator == 1, 'A4 (b/m)G - rho is a half-integer')
            nG += 1
    print('   %d random (d, P, x, q, tau, k, i): shift identity; %d with a wall solution: pair identities, closed form of G, half-integer; failures so far %d' % (n, nG, FAIL[0]))

# ---------------------------------------------------------------- B
def partB():
    print('B. the digit function D(k) against long division (KT-W3)')
    nd = 0
    for _ in range(60):
        d = random.randint(1, 30); P = next_prime(random.randint(5, 300), lambda p: p % 2 == 1)
        m = d * P; b = m + 1; m3 = m ** 3
        x = random.randint(1, m - 1); X = x ** 3
        N = 40
        # high end: digit j >= 1 of (x/m)^3 after the point
        r = X % m3   # X < m^3
        for j in range(1, N + 1):
            r *= b; dig = r // m3; r %= m3
            ok(dig == D(X, m, j - 1), 'B high digit'); nd += 1
        # low end: b-adic digits of -X/m^3
        MOD = b ** N
        val = (-X * pow(m3, -1, MOD)) % MOD
        for j in range(N):
            dig = val % b; val //= b
            ok(dig == D(X, m, -j - 1), 'B low digit'); nd += 1
    print('   %d digits compared (60 random bases and digits, 40 positions at each end); failures so far %d' % (nd, FAIL[0]))

# ---------------------------------------------------------------- C
def crt_digit(d, P, q, tau):
    """a digit x of base dP + 1 with q x^3 = tau (mod dP), P = 2 (mod 3), or None."""
    if q % P == 0: return None
    xp = pow(tau * pow(q, -1, P) % P, (2 * P - 1) // 3, P)
    sols = [y for y in range(d) if (q * y ** 3 - tau) % d == 0]
    if not sols: return None
    y = random.choice(sols)
    x = (xp + P * ((y - xp) * pow(P, -1, d) % d)) % (d * P) if d > 1 else xp
    return x if 0 < x < d * P and (q * x ** 3 - tau) % (d * P) == 0 else None

def partC():
    print('C. Lemma W on exact digits (KT-W1)')
    # (i) every digit, every q <= 12, small bases
    tot = [0, 0, 0, 0]; ncase = 0
    bases = [(2, 4003), (3, 3001), (4, 2003), (5, 1601), (7, 1201), (8, 1009), (9, 907), (11, 1009), (12, 911),
             (13, 809), (16, 1009), (24, 811), (4, 10007), (8, 5003), (11, 3001), (12, 4001), (16, 3001), (36, 1009)]
    for (d, P) in bases:
        m = d * P
        for x in range(1, m):
            if x % P == 0: continue
            X = x ** 3
            for q in range(1, 13):
                tau = cres(q * X, m)
                if not hyp(d, P, q, tau): continue
                zeta = (q * X - tau) // m
                ks = wall_solutions(d, P, q, tau, zeta, -2 * P, 2 * P)
                r = lemmaW_check(d, P, x, q, tau, ks)
                for i in range(4): tot[i] += r[i]
                ncase += 1
                ok(r[3] == 0, 'C(i) d=%d P=%d x=%d q=%d tau=%d' % (d, P, x, q, tau))
    print('   (i) %d bases, every digit, q <= 12: %d (x, q, tau) with the hypotheses; %d wall points: pair 1 equal %d, only pair 2 equal %d, NEITHER %d' % (len(bases), ncase, tot[0], tot[1], tot[2], tot[3]))
    # (ii) class digits inside the range of Theorem U
    tot = [0, 0, 0, 0]; ncase = 0
    for d in (11, 12, 13, 16, 17, 20, 21, 24, 36, 49, 100, 144, 1000, 7000, 200000):
        rr = min(d, 168723)
        P0 = 6216 * d * isqrt(isqrt(rr ** 7)) + 6216 * d      # >= 6216 * d * rr^(7/4) = P0(d), from above
        for rep in range(60):
            P = next_prime(P0 + random.randint(0, P0 // 4), lambda p: p % 3 == 2)
            q = random.randint(1, 4 * rr - 2)
            tb = int(259 * rr ** 0.75)
            tau = random.choice([1, -1]) * random.randint(max(1, tb // 2) if rep % 2 else 1, tb)
            x = crt_digit(d, P, q, tau)
            if x is None: continue
            m = d * P; X = x ** 3
            ok(hyp(d, P, q, tau), 'C(ii) hypotheses hold in the range of Theorem U')
            zeta = (q * X - tau) // m
            ks = wall_solutions(d, P, q, tau, zeta, -2 * P, 2 * P)
            r = lemmaW_check(d, P, x, q, tau, ks)
            for i in range(4): tot[i] += r[i]
            ncase += 1
            ok(r[3] == 0, 'C(ii) d=%d P=%d x=%d q=%d tau=%d' % (d, P, x, q, tau))
    print('   (ii) constructed digits, d in 11..200000, P in [P0(d), 1.25 P0(d)] (+ rounding), q <= 4r - 2, |tau| < 259 r^(3/4), r = min(d, 168723): %d digits; %d wall points: pair 1 equal %d, only pair 2 equal %d, NEITHER %d' % (ncase, tot[0], tot[1], tot[2], tot[3]))
    # (iii) the edge 6|tau| q d^2 ~ m
    tot = [0, 0, 0, 0]; ncase = 0
    for rep in range(3000):
        d = random.randint(1, 40); q = random.randint(1, 40)
        if q * d < 4: continue
        tau = random.choice([1, -1]) * random.randint(1, 60)
        P = next_prime(max(5, 6 * abs(tau) * q * d), lambda p: p % 3 == 2)
        x = crt_digit(d, P, q, tau)
        if x is None or not hyp(d, P, q, tau): continue
        m = d * P; X = x ** 3
        zeta = (q * X - tau) // m
        ks = wall_solutions(d, P, q, tau, zeta, -3 * P, 3 * P)
        r = lemmaW_check(d, P, x, q, tau, ks)
        for i in range(4): tot[i] += r[i]
        ncase += 1
        ok(r[3] == 0, 'C(iii) d=%d P=%d x=%d q=%d tau=%d' % (d, P, x, q, tau))
    print('   (iii) edge of the hypothesis (P the first prime = 2 mod 3 above 6|tau|qd): %d digits; %d wall points: pair 1 equal %d, only pair 2 equal %d, NEITHER %d' % (ncase, tot[0], tot[1], tot[2], tot[3]))
    # (iv) negative control: hypothesis 6|tau|q d^2 <= m violated by a factor 3..60, or q*d < 4
    tot = [0, 0, 0, 0]; ncase = 0
    for rep in range(3000):
        d = random.randint(1, 40); q = random.randint(1, 40)
        tau = random.choice([1, -1]) * random.randint(1, 60)
        P = next_prime(max(5, abs(tau) * q * d // random.randint(1, 10) + 2 * abs(tau) + 3), lambda p: p % 3 == 2)
        if tau % P == 0: continue
        x = crt_digit(d, P, q, tau)
        if x is None or hyp(d, P, q, tau): continue
        m = d * P; X = x ** 3
        zeta = (q * X - tau) // m
        ks = wall_solutions(d, P, q, tau, zeta, -3 * P, 3 * P)
        r = lemmaW_check(d, P, x, q, tau, ks)
        for i in range(4): tot[i] += r[i]
        ncase += 1
    print('   (iv) negative control (hypothesis violated): %d digits; %d wall points: pair 1 equal %d, only pair 2 equal %d, NEITHER %d (not failures: this shows the test can fail)' % (ncase, tot[0], tot[1], tot[2], tot[3]))

# ---------------------------------------------------------------- D
def partD(args):
    print('D. the KT-0 data against Lemma W (KT-W2)')
    meta = {}
    for ln in open(args[0]):
        b, d, P = map(int, ln.split()); meta[b] = (d, P)
    n = nv = bad = 0; worst = 0.0; worstrow = None; nover = 0; maxoverP = 0
    rows = set()                   # 7 bases occur in two lists: each digit-end once
    for fn in args[1:]:
        for ln in open(fn):
            w = ln.split()
            if not w or w[0] != 'E': continue
            rows.add((int(w[1]), int(w[2]), w[3], int(w[4])))
    for (b, x, side, e) in sorted(rows):
            d, P = meta[b]; m = b - 1; X = pow(x, 3, m)
            n += 1
            if x % P == 0: continue
            best = None
            for q in range(1, 201):
                tau = cres(q * X, m)
                if hyp(d, P, q, tau):
                    bound = P + 4 * q * d + (5 if side == 'K' else -1)
                    if best is None or bound < best[0]: best = (bound, q, tau)
            maxoverP = max(maxoverP, e - P)
            if best is None: continue
            nv += 1
            if e > best[0]: bad += 1; print('   VIOLATION', b, x, side, e, best)
            if e / best[0] > worst: worst = e / best[0]; worstrow = (b, d, P, x, side, e, best)
            if e > P: nover += 1
    ok(bad == 0, 'D: an end above the wall bound')
    print('   %d bases; %d digit-ends listed (end >= m/25) in the KT-0 files; %d have a class (q <= 200, tau) with the hypotheses of Lemma W; violations of end <= P + 4qd + 5 (K), P + 4qd - 1 (J): %d' % (len(meta), n, nv, bad))
    print('   largest end/bound %.5f at (b, d, P, x, side, end, (bound, q, tau)) = %s' % (worst, worstrow))
    print('   digit-ends longer than P: %d; largest end - P over all listed digit-ends: %d' % (nover, maxoverP))

# ---------------------------------------------------------------- E
def partE():
    print('E. constants and inequalities of Theorem U')
    getcontext().prec = 60
    al = Decimal(1) / Decimal(10)
    m = Decimal(2496644); b = m + 1
    t = (al * m - 6) / 2
    delta = (Decimal(1) / 2 - 8 / b ** 3) / (2 * b / t - Decimal(1) / 2)
    R = Decimal(6250)
    u = R.sqrt().sqrt() ** 3 / (t * delta.sqrt())
    # pi to 50 digits
    PI = Decimal('3.14159265358979323846264338327950288419716939937510')
    H = (m / t) / (PI * delta.sqrt() * (1 - u * u).sqrt())
    print('   H(1/10) recomputed from the definition of XII-5 (at m = B1 = 2,496,644, R = 6250): %s' % str(H)[:14])
    ok(H < Decimal('56.66'), 'E1 H(1/10) < 56.66')
    ok((2 * Decimal('56.66')) ** 4 * 27 < Decimal(259) ** 4, 'E2 2*56.66*27^(1/4) < 259')
    ok(6 * 259 * 4 == 6216, 'E3 6*259*4')
    # for integers d >= 11, r = min(d, 6249), any real P >= P0(d) := 1,982,880 * d * r^(7/4):
    #   (a) 6 * (3060 r^(3/4)) * (108 r) * d^2 <= d * P      (identity at P = P0, monotone in P)
    #   (b) P + 432 r d + 5 < d P / 10                         i.e. P (d - 10) > 10 (432 r d + 5)
    #   (c) d P >= 2,496,644 and P >= 6250
    # (a) is the definition of P0.  (b), (c) are checked with the integer lower bound P0 >= 1,982,880 * d * r
    # (r^(7/4) >= r), for every d in [11, 2*10^6] and then by monotonicity.
    bad = 0
    for d in range(11, 2000001):
        r = d if d < 168723 else 168723
        Plow = 6216 * d * r                      # <= P0(d) = 6216 d r^(7/4)
        if not (Plow >= 6250 and d * Plow >= 2496644 and Plow * (d - 10) > 10 * (16 * r * d + 5)): bad += 1
    ok(bad == 0, 'E4 inequalities (b), (c)')
    print('   d = 11 .. 2,000,000, at P = 6216 d r <= P0(d), r = min(d, 168723): P >= 6250, dP >= 2,496,644, P(d - 10) > 10(16 r d + 5): %d failures' % bad)
    for d in range(4, 11):
        Plo = Fr(6216 * d * isqrt(isqrt(d ** 7 * 10 ** 12)), 1000)      # <= P0(d), within 0.1 %
        ok(Plo >= 6250, 'E4 P0(d) >= 6250, d = %d' % d)
        print('   d = %d: P0(d) >= %d >= 6250; d*P0(d) >= %d, which is %s B1(1/10) = 2,496,644' % (d, Plo, d * Plo, '>=' if d * Plo >= 2496644 else 'BELOW'))
    ok(all(Fr(6216 * d * isqrt(isqrt(d ** 7 * 10 ** 12)), 1000) * d >= 2496644 for d in range(5, 11)), 'E4 d P0(d) >= B1 for d = 5..10')
    # P0 table
    for d in (4, 7, 8, 11, 12, 13, 16, 24, 100, 1000, 168723, 10 ** 6):
        r = min(d, 168723)
        print('   P0(%d) = 6216 * d * r^(7/4) = %.4g   (m0 = d P0 = %.4g, log(P0)/log(m0) = %.4f)' % (d, 6216 * d * r ** 1.75, 6216 * d * d * r ** 1.75, __import__('math').log(6216 * d * r ** 1.75) / __import__('math').log(6216 * d * d * r ** 1.75)))
    # E6: Corollary U'
    ok(103 ** 15 >= 6216 ** 4 * 10 ** 15, 'E6 10.3^(15/4) >= 6216')
    # 6216 * 168723^(7/4) < 8.74e12  <=>  6216^4 * 168723^7 < (8.74e12)^4
    ok(6216 ** 4 * 168723 ** 7 < (874 * 10 ** 10) ** 4, 'E6 6216 * 168723^(7/4) < 8.74e12')
    ok(296 ** 2 * 10 ** 8 >= 874 * 10 ** 10, 'E6 (2.96e6)^2 >= 8.74e12')
    ok(27 * 6249 == 168723, 'E6 27*6249')
    print("   E6: 10.3^(15/4) >= 6216; 6216 * 168723^(7/4) < 8.74e12; (2.96e6)^2 >= 8.74e12; 27*6249 = 168,723: exact integer comparisons")
    # E7: Corollaries 7 and 8
    ok(16 * 64 + 5 == 1029 and 16 * 16 + 5 == 261 and 16 * 49 + 5 == 789 and 4 * 12 * 7 + 5 == 341, 'E7 constants')
    ok(Fr(205800, 200) >= 1029, 'E7 m/200 >= 1,029 at m = 205,800')
    ok(8 ** 11 > 304 ** 4 and 7 ** 11 > 210 ** 4, 'E7 8^(11/4) > 304, 7^(11/4) > 210')
    ok(8 * 6216 * 304 > 10300000 and 8 * 6216 * 304 >= 447000, 'E7 m = 8 P0(8) > 1.03e7')
    ok(Decimal('56.66') * 7 < 397 and Decimal('56.66') * (Decimal(7) ** 3).sqrt().sqrt() < 397, 'E7 |tau| <= 396 at d = 7')
    ok(100 * 7 * 13 * 396 == 3603600 and 6 * 396 * 13 * 49 <= 7 * 3603600, 'E7 3,603,600')
    # P/2 + 7 + 42*13 + sqrt(14*13*P) < 7P/10 for P >= 3,603,600:  P/5 - 553 > sqrt(182 P)
    ok(all((Fr(P, 5) - 553) > 0 and (Fr(P, 5) - 553) ** 2 > 182 * P for P in (3603600, 10 ** 7, 10 ** 9, 10 ** 12)), 'E7 odd-q bound < m/10')
    ok(4 * 182 * 25 < 4 * 3603600, 'E7 derivative 1/5 - sqrt(182)/(2 sqrt(P)) > 0 for P > 1138')
    print('   E7: constants of Corollaries 4, 7, 8 (261; 789, 341, 396, 3,603,600; 1,029); P/5 - 553 > sqrt(182 P) at P >= 3,603,600')
    # qd >= 4 threshold in Lemma W: 5 b/m <= 3 q d / 2 for q d >= 4, m >= 5
    ok(all(Fr(5 * (m_ + 1), m_) <= Fr(3 * 4, 2) for m_ in range(5, 2000)), 'E5 5b/m <= 6 for m >= 5')
    print('   5b/m <= 3qd/2 for qd >= 4 and m >= 5: checked m = 5 .. 1999 (and 5(1 + 1/m) decreases)')

# ---------------------------------------------------------------- F
def partF():
    print('F. Proposition V: no nice number at all when 5 | m or m = 2 (mod 4) (brute force over all n)')
    def digs(n, b):
        out = []
        while n: out.append(n % b); n //= b
        return out
    res = {}
    for b in range(4, 41):
        m = b - 1
        cnt = 0
        # n^2 and n^3 together have b digits: n < b^(b/5 + 1); search all n with total length b
        n = 1
        while True:
            l2 = len(digs(n * n, b)); l3 = len(digs(n ** 3, b))
            if l2 + l3 > b: break
            if l2 + l3 == b:
                ds = digs(n * n, b) + digs(n ** 3, b)
                if len(set(ds)) == b: cnt += 1
            n += 1
            if n > 300000: cnt = None; break
        res[b] = cnt
    vac = [b for b in res if (b - 1) % 5 == 0 or (b - 1) % 4 == 2]
    done = [b for b in vac if res[b] is not None]
    ok(all(res[b] == 0 for b in done), 'F: a nice number in a base excluded by Proposition V')
    print('   bases 4..40 searched completely: %s' % sorted(b for b in res if res[b] is not None))
    print('   of these, excluded by Proposition V: %s, nice numbers found there: %d' % (done, sum(res[b] for b in done)))
    print('   bases with nice numbers among those searched: %s' % {b: res[b] for b in res if res[b]})

if __name__ == '__main__':
    if len(sys.argv) > 1 and sys.argv[1] == 'data':
        partD(sys.argv[2:])
    else:
        partA(); partB(); partC(); partE(); partF()
    print('TOTAL FAILURES: %d' % FAIL[0])
