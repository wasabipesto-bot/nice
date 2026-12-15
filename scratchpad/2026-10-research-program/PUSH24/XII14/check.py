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
    for d in (11, 12, 13, 16, 17, 20, 21, 24, 36, 49, 100, 144, 1000, 7000):
        rr = min(d, 6249)
        P0 = 1982880 * d * isqrt(isqrt(rr ** 7)) + 1982880 * d      # >= 1,982,880 * d * rr^(7/4), crude upper side
        for rep in range(40):
            P = next_prime(P0 + random.randint(0, P0), lambda p: p % 3 == 2)
            q = random.randint(1, 108 * rr - 1)
            tb = int(3060 * rr ** 0.75)
            tau = random.choice([1, -1]) * random.randint(1, tb)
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
    print('   (ii) constructed digits, d in 11..7000, P in [P0(d), 2 P0(d)], q < 108 min(d, 6249), |tau| < 3060 min(d, 6249)^(3/4): %d digits; %d wall points: pair 1 equal %d, only pair 2 equal %d, NEITHER %d' % (ncase, tot[0], tot[1], tot[2], tot[3]))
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
    for fn in args[1:]:
        for ln in open(fn):
            w = ln.split()
            if not w or w[0] != 'E': continue
            b, x, side, e = int(w[1]), int(w[2]), w[3], int(w[4])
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
    print('   %d digit-ends listed (end >= m/25) in the KT-0 files; %d have a class (q <= 200, tau) with the hypotheses of Lemma W; violations of end <= P + 4qd + 5 (K), P + 4qd - 1 (J): %d' % (n, nv, bad))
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
    ok(2 * Decimal('56.66') * 27 < 3060, 'E2 2*56.66*27 < 3060')
    ok(6 * 3060 * 108 == 1982880, 'E3 6*3060*108')
    # for integers d >= 11, r = min(d, 6249), any real P >= P0(d) := 1,982,880 * d * r^(7/4):
    #   (a) 6 * (3060 r^(3/4)) * (108 r) * d^2 <= d * P      (identity at P = P0, monotone in P)
    #   (b) P + 432 r d + 5 < d P / 10                         i.e. P (d - 10) > 10 (432 r d + 5)
    #   (c) d P >= 2,496,644 and P >= 6250
    # (a) is the definition of P0.  (b), (c) are checked with the integer lower bound P0 >= 1,982,880 * d * r
    # (r^(7/4) >= r), for every d in [11, 2*10^6] and then by monotonicity.
    bad = 0
    for d in range(11, 2000001):
        r = d if d < 6249 else 6249
        Plow = 1982880 * d * r
        if not (Plow * (d - 10) > 10 * (432 * r * d + 5) and d * Plow >= 2496644 and Plow >= 6250): bad += 1
    ok(bad == 0, 'E4 inequalities (b), (c)')
    print('   (b) P(d - 10) > 10(432 r d + 5), (c) dP >= 2,496,644, P >= 6250 at P = 1,982,880 d r <= P0(d): d = 11 .. 2,000,000 checked, %d failures' % bad)
    # P0 table
    for d in (11, 12, 13, 16, 24, 100, 1000, 6249, 10 ** 5):
        r = min(d, 6249)
        print('   P0(%d) = 1,982,880 * d * r^(7/4) = %.4g   (m0 = d P0 = %.4g, log(P0)/log(m0) = %.4f)' % (d, 1982880 * d * r ** 1.75, 1982880 * d * d * r ** 1.75, __import__('math').log(1982880 * d * r ** 1.75) / __import__('math').log(1982880 * d * d * r ** 1.75)))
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
