#!/usr/bin/env python3
"""XII-9 check: every lemma of PROOF.md on exact data.   python3 -I check.py [PARTS] > check.out
PARTS = string of part letters (default: all).  Parts:
  A  constants: sum 2F(j/9) = 8.5, wbar, Ebar >= exact error and decreasing, Fejer identities
  B  resonant frequencies: |U(jM)| = D_T(j x'^3/(3M)) for 3 | x; the Gauss-expansion bound for 3 !| x
  C  the class tables: S9, S1 are upper bounds of the true resonant part; unlisted classes and generic digits
     are below 1/2 - E; monotonicity of the lists in M0
  D  walls: Lemma W1 (difference), W3 (sweep), W4/W5 (a collision at the predicted positions), W6 (J, K),
     the kill-test digits of odd classes against the run bound, and Theorem W with G = 3 on the digits of K3
  E  the digits jM (J, K <= 13; J(3M), J(6M) <= 2, K = 7)
  F  Theorem 4 against the all-digit kill-test data (every digit with an end >= 0.0885 m is in K9)
  G  the class-restricted runs rd/ (cut 0.0885 m) and rd65/ (cut 0.065 m): complete, no long end, digit lists
     recomputed on a sample
  H  form (i) of the certificate (Theorem 1 of XII7) on real ends >= 0.0885 m at M ~ 10^6 (slow: about 3 min)
Exit status 0 iff every line is ok."""
import sys, os, glob, random, cmath, math, time
sys.dont_write_bytecode = True
HERE = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, HERE)
from math import gcd, pi, sqrt
from fractions import Fraction
import lib9 as L

OK = True
def report(name, ok, detail=''):
    global OK
    OK = OK and bool(ok)
    print('%-4s %s  %s' % (name, 'ok  ' if ok else 'FAIL', detail)); sys.stdout.flush()

def e(z): return cmath.exp(2j * pi * z)

def primes_from(a, n):
    out = []; M = a
    while len(out) < n:
        if L.isprime(M): out.append(M)
        M += 1
    return out

# ------------------------------------------------------------------------------------------------ A
def part_A():
    s = sum(2 * L.Ftr(j / 9) for j in range(1, 18))
    report('A1', abs(s - 8.5) < 1e-12, 'sum_{j<=17} 2F(j/9) = %.12f' % s)
    bad = 0; n = 0
    for M0 in (10 ** 6, 4 * 10 ** 6):
        b0 = 9 * M0 + 1
        for M in primes_from(M0, 3) + primes_from(7 * M0, 3):
            b = 9 * M + 1
            for j in range(1, 18):
                n += 1
                if 2 * L.Ftr(j * M / b) > L.wbar(j, b0) + 1e-15: bad += 1
    report('A2', bad == 0, '2F(jM/b) <= wbar_j(b0) on %d (M, j)' % n)
    bad = 0; n = 0; prev = {1: 1e9, 9: 1e9}; dec = True
    for k in range(0, 400):
        m = 9 * (10 ** 6 + 7919 * k * k)
        for d in (1, 9):
            eb, ex = L.Ebar(m, d), L.Eexact(m, d)
            n += 1
            if ex > eb + 1e-15: bad += 1
            if eb > prev[d] + 1e-15: dec = False
            prev[d] = eb
    report('A3', bad == 0 and dec, 'Ebar >= exact non-resonant error and Ebar decreasing on %d (m, d); Ebar_9(9e6) = %.6f, Ebar_1(9e6) = %.6f' % (
        n, L.Ebar(9 * 10 ** 6, 9), L.Ebar(9 * 10 ** 6, 1)))
    rnd = random.Random(1); bad = 0; mx = 0
    for _ in range(3000):
        T = rnd.randrange(2, 5000); z = rnd.uniform(-0.5, 0.5) * rnd.choice([1, 1e-2, 1e-4])
        d0 = sum((T - abs(k)) / T ** 2 * e(k * z) for k in range(-T + 1, T)).real if T < 60 else L.DT(T, z)
        d1 = L.DT(T, z)
        d2 = L.sinc(T * z) ** 2 * L.kappa(z)
        if abs(d0 - d1) > 1e-9 or abs(d1 - d2) > 1e-9 * max(1, d1): bad += 1
        if abs(z) > 1e-9 and d1 > 1 / (2 * T * abs(z)) ** 2 + 1e-12: bad += 1
        mx = max(mx, d1)
    report('A4', bad == 0 and mx <= 1 + 1e-12, 'D_T = sum w_T(k) e(kz) = sinc^2(Tz) kappa(z) <= min(1, 1/(2T||z||)^2), 3000 samples')

# ------------------------------------------------------------------------------------------------ B
def Nk(m, X, k):
    return X * (1 + k * m + (k * (k - 1) // 2) * m * m) % m ** 3

def U_res(m, x, T, k0, j):
    """U(jM) = sum_kappa w_T(kappa) e(jM phi(k0 + kappa)), phi(k) = N_k/m^3, from the definition."""
    X = x ** 3; mod = 9 * m * m
    s = 0j
    for kap in range(-T + 1, T):
        s += (T - abs(kap)) * e((j * Nk(m, X, k0 + kap) % mod) / mod)
    return s / T ** 2

def part_B():
    rnd = random.Random(2)
    worst = 0; n = 0
    for M in (1009, 2003, 3001):
        m = 9 * M
        for _ in range(4):
            x = 3 * rnd.randrange(1, 3 * M)
            if x % M == 0: continue
            T = rnd.randrange(50, M // 3); k0 = rnd.choice([rnd.randrange(T, 3 * T), -rnd.randrange(T + 1, 3 * T)])
            xi = Fraction(pow(x // 3, 3, 3 * M), 3 * M)
            for j in range(1, 18):
                u = abs(U_res(m, x, T, k0, j)); d = L.DT(T, float(j * xi % 1))
                worst = max(worst, abs(u - d)); n += 1
    report('B1', worst < 1e-9, '3 | x: | |U(jM)| - D_T(j x\'^3/(3M)) | <= %.1e on %d (digit, window, j), both ends' % (worst, n))
    worst = 0; worst2 = 0; n = 0
    for M in (1009, 2003, 3001):
        m = 9 * M
        for _ in range(4):
            x = rnd.randrange(1, m)
            if x % 3 == 0 or x % M == 0: continue
            T = rnd.randrange(50, M // 3); k0 = rnd.choice([rnd.randrange(T, 3 * T), -rnd.randrange(T + 1, 3 * T)])
            X = x ** 3
            for j in range(1, 18):
                p, r = L.pr(j)
                u = abs(U_res(m, x, T, k0, j))
                z = float(Fraction(j * X, 9 * m) % 1)
                bnd = sum(L.DT(T, z + t / r) for t in range(r)) / sqrt(r)
                rho = float(Fraction(p * X, m) % 1); rho = min(rho, 1 - rho)
                bnd2 = (L.DT(T, rho / r) + (r - 1) * r * r / T ** 2) / sqrt(r)
                worst = max(worst, u / bnd); worst2 = max(worst2, bnd / bnd2 if bnd2 > 0 else 0); n += 1
    report('B2', worst <= 1 + 1e-9 and worst2 <= 1 + 1e-9,
           '3 !| x: |U(jM)| <= r^-1/2 sum_t D_T(t/r + jX/(9m)) (largest ratio %.6f) <= r^-1/2 [D_T(rho_p/r) + (r-1)r^2/T^2] (largest ratio %.6f), %d cases' % (worst, worst2, n))

# ------------------------------------------------------------------------------------------------ C
def R9_true(m, x):
    M = m // 9; b = m + 1; T = L.Twin(m)
    y = pow(x // 3, 3, 3 * M)
    return sum(2 * L.Ftr(j * M / b) * L.DT(T, (j * y % (3 * M)) / (3 * M)) for j in range(1, 18))

def R1_true(m, x):
    M = m // 9; b = m + 1; T = L.Twin(m)
    X = pow(x, 3, 9 * m)
    tot = 0.0
    for j in range(1, 18):
        p, r = L.pr(j)
        z = (j * X % (9 * m)) / (9 * m)
        tot += 2 * L.Ftr(j * M / b) * sum(L.DT(T, z + t / r) for t in range(r)) / sqrt(r)
    return tot

def dich9(m, x, B=L.BCUT):
    """The dichotomy of PROOF 3.1 for a digit 3 | x: None (no small frequency) or (q0, t)."""
    M = m // 9; T = L.Twin(m); y = pow(x // 3, 3, 3 * M)
    Z = [j for j in range(1, 18) if T * abs(L.cres(j * y, 3 * M)) / (3 * M) <= B]
    if not Z: return None
    j = Z[0]; a = (j * y - L.cres(j * y, 3 * M)) // (3 * M)
    g = gcd(a, j); q0 = j // g; a //= g
    t = q0 * y - 3 * M * a
    assert all(jj % q0 == 0 for jj in Z)
    return q0, t

def dich1(m, x, B=L.BCUT):
    T = L.Twin(m); X = pow(x, 3, m)
    Z = [p for p in L.P12 if T * abs(L.cres(p * X, m)) / m / 9 <= B]
    if not Z: return None
    p = Z[0]; a = (p * X - L.cres(p * X, m)) // m
    g = gcd(a, p); q0 = p // g; a //= g
    tau = q0 * X - m * a
    assert all(pp % q0 == 0 for pp in Z)
    return q0, tau

def part_C():
    M0 = 10 ** 6
    thr9, t9 = L.table9(M0); thr1, t1 = L.table1(M0)
    set9 = {(q, t) for q, t, s in t9}; set1 = {(q, t) for q, t, s in t1}
    res9 = sorted((q, t) for q, t in set9 if q % 2 == 0 and (q, t) != (2, 1))
    res1 = {}
    for q, t in sorted(set1):
        if q % 2 == 0: res1.setdefault(q, []).append(t)
    report('C0', res9 == [(2, 3), (4, 1), (4, 3), (6, 3), (8, 1)] and sorted(res1) == [2, 4, 8],
           'M0 = 10^6: residual classes 3 | x: %s; 3 !| x: %s' % (res9, res1))
    rnd = random.Random(3)
    primes = primes_from(M0, 4) + [p for a in (1234567, 1777000, 3 * 10 ** 6, 10 ** 7, 5 * 10 ** 7, 4 * 10 ** 8) for p in primes_from(a, 2)]
    # C1: classes of 3 | x
    n = 0; bad = 0; worst_un = 0; worst_ratio = 0; nun = 0
    for M in primes:
        m = 9 * M; ex = L.Eexact(m, 9)
        for q0 in range(1, 18):
            for t in range(1, 13):
                for sg in (1, -1):
                    for x in L.class9_digits(M, q0, sg * t):
                        r = R9_true(m, x); s = L.S9(q0, t, M0); n += 1
                        worst_ratio = max(worst_ratio, r / s)
                        if r > s + 1e-12: bad += 1
                        if dich9(m, x) != (q0, sg * t): bad += 1
                        if (q0, t) not in set9:
                            nun += 1; worst_un = max(worst_un, r + ex)
                            if r + ex >= 0.5: bad += 1
    report('C1', bad == 0, '3 | x: %d class digits (q0 <= 17, |t| <= 12, %d primes M >= 10^6): true resonant part <= S9 (largest ratio %.4f), dichotomy recovers (q0, t); %d digits of unlisted classes: largest R + E = %.4f < 1/2' % (
        n, len(primes), worst_ratio, nun, worst_un))
    # C2: classes of 3 !| x
    n = 0; bad = 0; worst_un = 0; worst_ratio = 0; nun = 0
    for M in primes:
        m = 9 * M; ex = L.Eexact(m, 1)
        for q0 in L.P12:
            for tau in range(1, 130):
                if gcd(q0, tau) != 1 or ((tau - q0) % 9 and (tau + q0) % 9): continue
                for sg in (1, -1):
                    for x in L.class1_digits(M, q0, sg * tau):
                        r = R1_true(m, x); s = L.S1(q0, tau, M0); n += 1
                        worst_ratio = max(worst_ratio, r / s)
                        if r > s + 1e-12: bad += 1
                        if dich1(m, x) != (q0, sg * tau): bad += 1
                        if (q0, tau) not in set1:
                            nun += 1; worst_un = max(worst_un, r + ex)
                            if r + ex >= 0.5: bad += 1
    report('C2', bad == 0, '3 !| x: %d class digits (q0 in P12, |tau| < 130): true resonant bound <= S1 (largest ratio %.4f), dichotomy recovers (q0, tau); %d digits of unlisted classes: largest R + E = %.4f < 1/2' % (
        n, worst_ratio, nun, worst_un))
    # C3: generic digits and digits near rationals with large t
    n = 0; bad = 0; nz = 0; mx = 0
    for M in primes[:8]:
        m = 9 * M
        for _ in range(1500):
            x = rnd.randrange(1, m)
            if x % M == 0: continue
            if x % 3 == 0:
                d = dich9(m, x); r = R9_true(m, x)
                bound = L.S9_empty(M0) if d is None else L.S9(d[0], abs(d[1]), M0)
                lim = 0.5 - L.Eexact(m, 9)
            else:
                d = dich1(m, x); r = R1_true(m, x)
                bound = L.S1_empty(M0) if d is None else L.S1(d[0], abs(d[1]), M0)
                lim = 0.5 - L.Eexact(m, 1)
            n += 1; nz += d is not None; mx = max(mx, r)
            if r > bound + 1e-12 or r >= lim: bad += 1
    report('C3', bad == 0, '%d random digits (%d with a small frequency): resonant part <= bound of the dichotomy, largest %.4f, all < 1/2 - E' % (n, nz, mx))
    ok = True
    for M1 in (1500000, 4000000, 10 ** 7, 10 ** 8):
        a9 = {(q, t) for q, t, s in L.table9(M1)[1]}; a1 = {(q, t) for q, t, s in L.table1(M1)[1]}
        ok = ok and a9 <= set9 and a1 <= set1
    a9 = sorted((q, t) for q, t, s in L.table9(10 ** 8)[1] if q % 2 == 0)
    a1 = sorted((q, t) for q, t, s in L.table1(10 ** 8)[1] if q % 2 == 0)
    report('C4', ok, 'the lists shrink with M0 (1.5e6, 4e6, 1e7, 1e8 inside the list of 1e6); even classes left at M0 = 10^8: 3 | x %s, 3 !| x %s' % (a9, a1))

# ------------------------------------------------------------------------------------------------ D
def Ffrac(m, X, k):
    return Fraction(X * (k * (k - 1) // 2)) + Fraction(X * k, m) + Fraction(X, m * m)

def wall_data(m, x, q):
    M = m // 9; X = x ** 3
    tau = L.cres(q * X, m); P = (q * X - tau) // m
    assert q * X == P * m + tau and tau % M != 0
    S0 = (1 - 2 * P * pow(tau, -1, M)) % M
    return M, X, P, tau, S0

def part_D():
    rnd = random.Random(4)
    Gc = 9
    tests = []          # (M, x, q)
    for M in primes_from(60000, 3) + primes_from(250000, 2):
        for t in (1, -1, 2, -4):
            for x in L.class9_digits(M, 1, t)[:2]: tests.append((M, x, 1))
        for t in (3, -3):
            for x in L.class9_digits(M, 3, t)[:1]: tests.append((M, x, 1))
        for x in L.class9_digits(M, 5, 1)[:1] + L.class9_digits(M, 7, -1)[:1]: tests.append((M, x, None))
        for tau in (8, -10, 17):
            for x in L.class1_digits(M, 1, tau)[:2]: tests.append((M, x, 1))
        for x in L.class1_digits(M, 5, 4)[:1] + L.class1_digits(M, 5, -13)[:1]: tests.append((M, x, 5))
        for x in L.class1_digits(M, 7, 2)[:1] + L.class1_digits(M, 7, -11)[:1]: tests.append((M, x, 7))
    n1 = n3 = n4 = 0; bad1 = bad3 = bad4 = 0; ndig = 0; wmax = 0.0; lam_max = 0.0; th_min = 1.0
    bad6 = 0; n6 = 0; worst6 = 0.0
    for (M, x, q) in tests:
        m = 9 * M; b = m + 1
        if q is None:
            cl = L.classify(m, x); q = cl[1]
        Mx, X, P, tau, S0 = wall_data(m, x, q)
        if M < 100 * Gc * q * abs(tau): continue
        ndig += 1
        for _ in range(6):
            S = S0 + M * rnd.randrange(-3, 4)
            e0 = 1 if S % 2 else 2
            # W1 for a few e''
            for epp in (e0, e0 + 2, e0 + 4 * rnd.randrange(1, 40)):
                ee = Gc * q * epp; k1, k2 = (S + ee) // 2, (S - ee) // 2
                d = (Ffrac(m, X, k1) - Ffrac(m, X, k2) - Fraction(tau * epp, M)) / m
                n1 += 1
                if d.denominator != 1: bad1 += 1
            # W3 sweep
            def k2w(w): return (S - Gc * q * (e0 + 4 * w)) // 2
            def Theta(w): return Fraction(tau * w, M) * (Gc * q * (e0 + 2 * w) - 2) - Fraction(2 * tau * w, Gc * M * M)
            for w in (1, 2, 3, rnd.randrange(4, 60)):
                d = L.psi_frac(b, x, k2w(w)) - L.psi_frac(b, x, k2w(0)) - Theta(w)
                n3 += 1
                if d.denominator != 1: bad3 += 1
            # W5 choice and W4 collision
            w = 1
            while abs(tau) * w * (Gc * q * (e0 + 2 * w) - 2) * 4 < M: w += 1
            th = Theta(w); dist = abs(th - round(th))
            lam = Fraction(abs(tau) * (e0 + 4 * w) * b, M * m)
            n4 += 1
            okw = w < 1 + sqrt(M / (8 * Gc * q * abs(tau))) and dist >= lam
            pairs = [((S + Gc * q * ep) // 2, (S - Gc * q * ep) // 2) for ep in (e0, e0 + 4 * w)]
            coll = any(L.cube_digit(b, x, k1) == L.cube_digit(b, x, k2) for k1, k2 in pairs)
            if not (okw and coll): bad4 += 1
            wmax = max(wmax, w / (1 + sqrt(M / (8 * Gc * q * abs(tau))))); lam_max = max(lam_max, float(lam)); th_min = min(th_min, float(dist))
        # W6
        bound = L.wall_bound(M, q, tau)
        J = L.J_exact(b, x, cap=int(bound) + 50); K = L.K_exact(b, x, cap=int(bound) + 60)
        n6 += 1; worst6 = max(worst6, J / bound, (K - 6) / bound)
        if J > bound or K > bound + 6: bad6 += 1
    report('D1', bad1 == 0 and n1 > 0, 'Lemma W1: F(k1) - F(k2) = tau e\'\'/M (mod m), exact, %d pairs on %d digits (3 | x and 3 !| x, q = 1, 5, 7)' % (n1, ndig))
    report('D2', bad3 == 0 and n3 > 0, 'Lemma W3: psi(k2(w)) - psi(k2(0)) = Theta(w) (mod 1), exact, %d cases' % n3)
    report('D3', bad4 == 0 and n4 > 0, 'Lemmas W4, W5: on %d walls the chosen w is within its bound (largest ratio %.3f), ||Theta|| >= lambda (least ||Theta|| %.4f, largest lambda %.4f), and two equal cube digits at the predicted positions' % (
        n4, wmax, th_min, lam_max))
    report('D4', bad6 == 0 and n6 > 0, 'Lemma W6: exact J <= bound and K <= bound + 6 for %d digits (largest end/bound %.4f)' % (n6, worst6))
    # D5: kill-test digits of odd classes
    files = sorted(glob.glob(os.path.join(HERE, 'kt_high.*.out')) + glob.glob(os.path.join(HERE, 'kt_low.*.out')))
    n = 0; bad = 0; worst = 0.0; nskip = 0
    for fn in files:
        for ln in open(fn):
            w = ln.split()
            if not w or w[0] != 'E': continue
            b, x, end = int(w[1]), int(w[2]), int(w[4]); m = b - 1; M = m // 9
            if x % 3 or x % M == 0: continue
            best = None
            for q in (1, 5, 7, 11, 13, 17):
                tau = L.cres(q * x ** 3, m)
                if tau % M and M >= 900 * q * abs(tau):
                    bd = L.wall_bound(M, q, tau) + 6
                    if best is None or bd < best: best = bd
            if best is None: nskip += 1; continue
            n += 1; worst = max(worst, end / best)
            if end > best: bad += 1
    report('D5', bad == 0 and (n > 0 or not files), 'kill-test digits with an odd wall representation in range (M >= 900 q|tau|): %d digit-ends, all <= run bound + 6 (largest ratio %.5f); %d listed digit-ends without one (classes with even q0, or M below the hypothesis)' % (n, worst, nskip))

def part_D6():
    """Theorem W with G = 3: the digits of K3 (x = 3x', 3x'^3 = +-1 mod M; x^3 = P m +- 9)."""
    rnd = random.Random(6); Gc = 3; q = 1
    n1 = n3 = n4 = n6 = 0; bad = 0; worst = 0.0
    for M in primes_from(30000, 4) + primes_from(120000, 2):
        m = 3 * M; b = m + 1
        for sg in (1, -1):
            for xp in L.cube_roots(sg * pow(3, -1, M) % M, M):
                x = 3 * xp; X = x ** 3
                tau = L.cres(X, m); P = (X - tau) // m
                if abs(tau) != 9 or M < 100 * Gc * q * abs(tau): bad += 1; continue
                S0 = (1 - 2 * P * pow(tau, -1, M)) % M
                for _ in range(4):
                    S = S0 + M * rnd.randrange(-3, 4); e0 = 1 if S % 2 else 2
                    for epp in (e0, e0 + 4 * rnd.randrange(1, 30)):
                        ee = Gc * q * epp; k1, k2 = (S + ee) // 2, (S - ee) // 2
                        d = (Ffrac(m, X, k1) - Ffrac(m, X, k2) - Fraction(tau * epp, M)) / m
                        n1 += 1; bad += d.denominator != 1
                    def k2w(w): return (S - Gc * q * (e0 + 4 * w)) // 2
                    def Theta(w): return Fraction(tau * w, M) * (Gc * q * (e0 + 2 * w) - 2) - Fraction(2 * tau * w, Gc * M * M)
                    for w in (1, 3, rnd.randrange(4, 40)):
                        d = L.psi_frac(b, x, k2w(w)) - L.psi_frac(b, x, k2w(0)) - Theta(w)
                        n3 += 1; bad += d.denominator != 1
                    w = 1
                    while abs(tau) * w * (Gc * q * (e0 + 2 * w) - 2) * 4 < M: w += 1
                    th = Theta(w); dist = abs(th - round(th)); lam = Fraction(abs(tau) * (e0 + 4 * w) * b, M * m)
                    pairs = [((S + Gc * q * ep) // 2, (S - Gc * q * ep) // 2) for ep in (e0, e0 + 4 * w)]
                    coll = any(L.cube_digit(b, x, k1) == L.cube_digit(b, x, k2) for k1, k2 in pairs)
                    n4 += 1; bad += not (dist >= lam and coll and w < 1 + sqrt(M / (8 * Gc * q * abs(tau))))
                bound = L.wall_bound(M, q, tau, Gc)
                J = L.J_exact(b, x, cap=int(bound) + 50); K = L.K_exact(b, x, cap=int(bound) + 60)
                n6 += 1; worst = max(worst, J / bound, (K - 6) / bound, )
                bad += J > bound or K > bound + 6
    report('D6', bad == 0 and n6 > 0, 'Theorem W with G = 3 (digits of K3, x^3 = P m +- 9): W1 on %d pairs, W3 on %d sweeps, a collision at the predicted positions on %d walls; exact J <= bound, K <= bound + 6 for %d digits (largest end/bound %.4f; bound = M/2 + 1 + 3(6 + sqrt(2M/27)))' % (
        n1, n3, n4, n6, worst))

# ------------------------------------------------------------------------------------------------ E
def part_E():
    bad = 0; n = 0; mxJ = mxK = 0
    for M in (1009, 2003, 5003, 10007, 20011):
        m = 9 * M; b = m + 1
        for j in range(1, 9):
            x = j * M
            J = L.J_exact(b, x); K = L.K_exact(b, x); n += 1
            mxJ = max(mxJ, J); mxK = max(mxK, K)
            if j % 3 == 0 and not (J <= 2 and K == 7): bad += 1
            if J > 12 or K > 13: bad += 1
    report('E1', bad == 0, 'digits jM, j = 1..8, five bases: largest J = %d, largest K = %d; J(3M), J(6M) <= 2 and K = 7' % (mxJ, mxK))

# ------------------------------------------------------------------------------------------------ F
def part_F():
    files = sorted(glob.glob(os.path.join(HERE, 'kt_high.*.out')) + glob.glob(os.path.join(HERE, 'kt_low.*.out')))
    if not files:
        report('F1', True, 'no kill-test output files here (skipped)'); return
    nb = 0; nbig = 0; nlong = 0; bad = 0; mxnon = 0.0; mxnon6 = 0.0; nb6 = 0
    M0 = 10 ** 6
    for fn in files:
        for ln in open(fn):
            w = ln.split()
            if not w: continue
            if w[0] == 'B':
                nb += 1; nb6 += (int(w[1]) - 1) // 9 >= M0
            if w[0] != 'E': continue
            b, x, end = int(w[1]), int(w[2]), int(w[4]); m = b - 1; M = m // 9
            cl = L.classify(m, x)
            inK = cl[0] == 9 and cl[1] == 2 and abs(cl[2]) == 1
            if not inK:
                mxnon = max(mxnon, end / m)
                if M >= M0: mxnon6 = max(mxnon6, end / m)
            if end >= L.Eend(m):
                nlong += 1
                if not inK: bad += 1
    report('F1', bad == 0, 'all-digit kill test, %d bases (%d with M >= 10^6): %d digit-ends >= ceil(0.0885 m), every one in K9; largest end of a digit outside K9: %.5f m (all bases), %.5f m (M >= 10^6)' % (
        nb, nb6, nlong, mxnon, mxnon6))

# ------------------------------------------------------------------------------------------------ G
def fnv(hs, s):
    for ch in s.encode():
        hs ^= ch; hs = hs * 1099511628211 % (1 << 64)
    return hs

def check_rd(tag, sub, num, den, recompute):
    files = sorted(glob.glob(os.path.join(HERE, sub, 'r_*.out')))
    if not files:
        report(tag + '1', True, 'no %s/ outputs here (skipped)' % sub); return
    seen = {}; nlong = 0; ndig = 0; nund = 0; complete = True
    lo = min(int(os.path.basename(f).split('_')[1]) for f in files); hi = max(int(os.path.basename(f).split('_')[2].split('.')[0]) for f in files)
    for fn in files:
        lines = open(fn).read().split('\n')
        if 'RDIG-END' not in lines: complete = False
        for ln in lines:
            w = ln.split()
            if not w: continue
            if w[0] == 'L': nlong += 1
            if w[0] == 'S':
                b = int(w[1]); kv = dict(t.split('=') for t in w[2:])
                if b in seen: complete = False
                seen[b] = kv; ndig += int(kv['n']); nund += int(kv['und'])
    sieve = bytearray([1]) * (hi + 1); sieve[0:2] = b'\x00\x00'
    i = 2
    while i * i <= hi:
        if sieve[i]: sieve[i * i::i] = bytearray(len(range(i * i, hi + 1, i)))
        i += 1
    primes = [M for M in range(lo, hi) if sieve[M]]
    missing = [M for M in primes if 9 * M + 1 not in seen]
    cut_ok = all(int(seen[9 * M + 1]['C']) == -((-num * 9 * M) // den) for M in primes if 9 * M + 1 in seen)
    report(tag + '1', complete and not missing and len(seen) == len(primes) and cut_ok,
           'class-restricted run %s/: %d files, every prime M in [%d, %d) present once (%d bases, b from %d to %d), cut = ceil(%d m/%d) in each' % (
               sub, len(files), lo, hi, len(primes), min(seen), max(seen), num, den))
    longs = sum(int(kv['long']) for kv in seen.values())
    report(tag + '2', longs == 0 and nlong == 0, '%d digits of the residual classes tested, %d left undecided by the sieve, digit-ends >= the cut: %d' % (ndig, nund, longs))
    if not recompute: return seen
    # recompute the digit lists of a sample
    M0 = 10 ** 6
    _, t9 = L.table9(M0); _, t1 = L.table1(M0)
    c9 = [(q, t) for q, t, s in t9 if q % 2 == 0 and not (q == 2 and t == 1)]
    c1 = [(q, t) for q, t, s in t1 if q % 2 == 0]
    rnd = random.Random(7); bad = 0; smp = rnd.sample(primes, min(300, len(primes))); nbr = 0
    for M in smp:
        ds = set()
        for q, t in c9:
            for sg in (1, -1): ds.update(L.class9_digits(M, q, sg * t))
        for q, t in c1:
            for sg in (1, -1): ds.update(L.class1_digits(M, q, sg * t))
        ds = sorted(ds)
        # brute-force cross-check of the class membership on the list itself
        m = 9 * M
        for x in ds:
            cl = L.classify(m, x)
            if not (cl[0] in (1, 9) and cl[1] is not None and cl[1] % 2 == 0): bad += 1
        hs = 1469598103934665603
        for x in ds: hs = fnv(hs, '%d ' % x)
        kv = seen[9 * M + 1]
        if int(kv['n']) != len(ds) or kv['chk'] != '%016x' % hs: bad += 1
        nbr += 1
    report(tag + '3', bad == 0, 'digit lists recomputed for %d sampled primes: same count and checksum; every listed digit has an even least denominator' % nbr)
    return seen

def part_G():
    a = check_rd('G', 'rd', 177, 2000, True)
    b = check_rd('G6', 'rd65', 13, 200, False)
    if a and b:
        same = set(a) == set(b) and all(a[k]['n'] == b[k]['n'] and a[k]['chk'] == b[k]['chk'] for k in a)
        report('G64', same, 'rd65/ tests the same digit lists as rd/ (same bases, counts and checksums)')

# ------------------------------------------------------------------------------------------------ H
def certificate_form_i(b, x, side, end):
    """Left and right side of form (i) of Theorem 1 (XII7) for the real end of length `end` of the digit x."""
    m = b - 1; M = m // 9; X = x ** 3
    E = end; T = (E - 5) // 2; n2 = (T + 1) // 2
    q2, s = divmod(x * x, m)
    if side == 'K':
        sq, cu = L.high_digits(b, x, 2 * T + 4)
        z2 = 0
        while sq[z2] == 0: z2 += 1
        z3 = 0
        while cu[z3] == 0: z3 += 1
        A = -s
        def lpos(p): return (q2 + p * s) % m            # digit number p >= 1
        def ydig(p): return sq[p - 1]
        kc = z2 + T; k0 = z3 + T - 1                      # cube digit j <-> k = j - 1
        def cdig(k): return cu[k]
    else:
        sq, cu = L.low_digits(b, x, 2 * T + 2)
        A = s + 1
        def lpos(p): return (p * s - q2 - 1) % m          # position p >= 2
        def ydig(p): return sq[p]
        kc = T + 1; k0 = -T                               # cube position j <-> k = -j - 1
        def cdig(k): return cu[-k - 1]
    # the windows are pairwise distinct digits
    P = [ydig(kc + i) for i in range(-T + 1, T)]; Q = [cdig(k0 + i) for i in range(-T + 1, T)]
    distinct = len(set(P) | set(Q)) == len(P) + len(Q)
    forms = all((A + lpos(kc + i) - ydig(kc + i)) % b == 0 for i in range(-T + 1, T, 97))
    forms = forms and all(L.cube_digit(b, x, k0 + i) == cdig(k0 + i) for i in range(-T + 1, T, 9973))
    a = [lpos(kc + i) for i in range(T)]; bb = [(j * s) % m for j in range(T)]
    sa = sorted(range(T), key=lambda i: a[i]); sb = sorted(range(T), key=lambda i: bb[i])
    if a[sa[T - n2]] >= bb[sb[n2 - 1]]:
        I = sa[T - n2:]; J = sb[:n2]; eps = 0
    else:
        I = sa[:n2]; J = sb[T - n2:]; eps = 1
    rnd = random.Random(5); split = True
    for _ in range(400):
        i = rnd.choice(I); j = rnd.choice(J)
        if (A + eps * m + a[i] - bb[j] - ydig(kc + i - j)) % b: split = False
    mod = 9 * m * m
    lhs = 0.0; absum = 0.0
    N0 = [Nk(m, X, k0 + kap) % mod for kap in range(-T + 1, T)]
    wts = [(T - abs(kap)) for kap in range(-T + 1, T)]
    for j in range(0, 19):
        h = j * M
        if j == 0:
            lhs += 0.5; continue
        Ph = sum(e(-(h * a[i] % b) / b) for i in I) / n2
        Qh = sum(e(-(h * bb[i] % b) / b) for i in J) / n2
        V = e(-(h * (A + eps * m) % b) / b) * Ph * Qh.conjugate()
        U = sum(w * e((j * n % mod) / mod) for w, n in zip(wts, N0)) / T ** 2
        term = L.Ftr(h / b) * (e(-h / (2 * b)) * V * U).real
        lhs += 2 * term
        if j <= 17: absum += 2 * L.Ftr(h / b) * abs(V) * abs(U)
    rho = sqrt(M) / T
    rhs = rho * (b / n2 - 0.5) + pi * pi / (12 * b ** 3)
    return dict(T=T, n2=n2, distinct=distinct, forms=forms, split=split, lhs=lhs, rhs=rhs, absum=absum, star=absum + rho * (b / n2 - 0.5) + 3 * pi * pi / (4 * b ** 3))

def part_H():
    cases = [(9000352, 385980, 'K', 923649), (9001090, 3351, 'J', 833124), (9002602, 1956387, 'K', 972989), (9002728, 320538, 'J', 939766)]
    ok = True; det = []
    for (b, x, side, end) in cases:
        m = b - 1
        true_end = L.K_exact(b, x) if side == 'K' else L.J_exact(b, x)
        r = certificate_form_i(b, x, side, end)
        good = true_end == end and r['distinct'] and r['forms'] and r['split'] and r['lhs'] <= r['rhs'] and r['star'] >= 0.5
        ok = ok and good
        det.append('b=%d x=%d %s=%d (%.4f m): windows distinct %s, split ok %s, resonant sum incl. h=0: %.4f <= %.4f; (*) 1/2 <= %.3f' % (
            b, x, side, end, end / m, r['distinct'], r['split'], r['lhs'], r['rhs'], r['star']))
    report('H1', ok, 'form (i) of the certificate on real ends at M ~ 10^6 (digits of K9), full windows T = floor((end - 5)/2):')
    for d in det: print('       ' + d)

def main():
    parts = sys.argv[1] if len(sys.argv) > 1 else 'ABCDEFGH'
    t0 = time.time()
    for p in parts:
        {'A': part_A, 'B': part_B, 'C': part_C, 'D': lambda: (part_D(), part_D6()), 'E': part_E, 'F': part_F, 'G': part_G, 'H': part_H}[p]()
    print('parts %s, %.0f s, %s' % (parts, time.time() - t0, 'ALL OK' if OK else 'SOME FAILED'))
    sys.exit(0 if OK else 1)

main()
