#!/usr/bin/env python3
"""XII-13 checks: every lemma of PROOF.md on exact data.   python3 -I check.py [PARTS]  > check.out
PARTS: a string of part letters (default: all).  Exit status 0 iff every part passes.
Parts N and P need the binaries exc3, probe3 and ends (cc -O2; see NOTES.md) next to this file."""
import sys, os, random, time, cmath, subprocess
from math import sqrt, pi, sin, cos, gcd, floor, ceil
from fractions import Fraction
sys.dont_write_bytecode = True
HERE = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, HERE)
import lib13 as L

NUM, DEN = L.ALPHA_NUM, L.ALPHA_DEN
AL = L.ALPHA
S2CL = ((2, 1), (2, 3), (2, 5), (3, 1), (3, 2), (3, 4))          # classes of 3 | x closed at the bar 7/100
S1CL = ((1, 2), (1, 3), (1, 4), (1, 5), (1, 6))                  # classes of S (bar 13/100)
MA_S2 = {(2, 1): 7875024, (2, 3): 7209225, (2, 5): 5461959, (3, 1): 7093566, (3, 2): 3511365, (3, 4): 4920412}
PROF_S2 = {(2, 1): (100, 100), (2, 3): (60, 60), (2, 5): (30, 80), (3, 1): (80, 80), (3, 2): (40, 60), (3, 4): (40, 60)}
MA_S1 = {(1, 2): 1251367, (1, 3): 576831, (1, 4): 1018154, (1, 5): 1584431, (1, 6): 2276752}
PROF_S1 = {(1, 2): (40, 60), (1, 3): (20, 60), (1, 4): (20, 80), (1, 5): (20, 100), (1, 6): (20, 100)}
FAILS = []

def report(part, ok, msg):
    print('[%s] %s  %s' % (part, 'ok  ' if ok else 'FAIL', msg)); sys.stdout.flush()
    if not ok: FAILS.append(part)

def nextp(n):
    return L.next_prime(n + 1)

def E7(m): return L.Eend(m, NUM, DEN)
def E13(m): return L.Eend(m, L.BETA_NUM, L.BETA_DEN)

def classdig3(M, cls):
    out = []
    for q0, t in cls:
        for sg in (1, -1):
            for x in L.class3_digits(M, q0, sg * t): out.append((q0, sg * t, x))
    return out

def Uval(b, x, h, k0, T):
    """U(h) = sum_kappa w_T(kappa) e(h phi(k0 + kappa)) from the definition (exact residues modulo m^3)."""
    m = b - 1; m3 = m ** 3; X = x ** 3
    tot = 0j
    for kap in range(-T + 1, T):
        k = k0 + kap
        nu = (X * (k * (k - 1) // 2) * m * m + X * k * m + X) % m3
        tot += (T - abs(kap)) / T ** 2 * cmath.exp(2j * pi * ((h * nu) % m3) / m3)
    return tot

# ---------------------------------------------------------------------------------------------------- A
def part_A():
    bad = 0
    # F: closed form properties used
    for i in range(0, 2001):
        t = i / 1000.0
        if L.Ftr(t) < -1e-15: bad += 1
        if i and L.Ftr(t) > L.Ftr((i - 1) / 1000.0) + 1e-15: bad += 1
    s = sum(2 * L.Ftr(j / 3) for j in range(1, 6))
    if abs(s - 2.5) > 1e-12: bad += 1
    # wbar: 2F(jM/b) <= 2F(j/3) + 5/(3 b0) for b >= b0
    n = 0
    for M0 in (10007, 1000003, 3700001, 44184961):
        for M in (M0, nextp(2 * M0), nextp(17 * M0)):
            b = 3 * M + 1
            for j in range(1, 6):
                n += 1
                if 2 * L.Ftr(j * M / b) > L.wbar(j, 3 * M0 + 1) + 1e-15: bad += 1
    report('A1', bad == 0, 'F >= 0 and nonincreasing on a grid; sum_{j=1..5} 2F(j/3) = %.12f; 2F(jM/b) <= wbar_j in %d cases' % (s, n))
    # Lemma 4: Ebar >= exact non-resonant term, Ebar decreasing
    bad = 0; n = 0; worst = 0
    for al, num, den in ((0.07, 7, 100), (0.13, 13, 100)):
        prev = {1: 9e9, 3: 9e9}
        for M in (2003, 20011, 200003, 1200007, 3700001, 7875031, 44184961, 400000009, 10 ** 10 + 19):
            m = 3 * M
            for d in (1, 3):
                e = L.Ebar(m, d, al); ex = L.Eexact(m, d, num, den); n += 1
                if ex > e + 1e-12 or e > prev[d]: bad += 1
                worst = max(worst, ex / e); prev[d] = e
                T = (L.Eend(m, num, den) - 5) // 2
                if not ((al * m - 6) / 2 <= T <= (al * m - 4) / 2 + 1e-9): bad += 1
    report('A2', bad == 0, 'Lemma 4: (alpha m - 6)/2 <= T <= (alpha m - 4)/2, exact non-resonant term <= Ebar_d (largest ratio %.6f), Ebar_d decreasing; %d cases at the bars 7/100 and 13/100' % (worst, n))
    # D_T = sinc^2 kappa, D_T <= 1/(2T||z||)^2
    rng = random.Random(1); bad = 0
    for _ in range(3000):
        T = rng.randrange(2, 5000); z = rng.uniform(-0.5, 0.5)
        dt = L.DT(T, z)
        if abs(z) > 1e-9:
            if abs(dt - L.sinc(T * z) ** 2 * L.kappa(z)) > 1e-9: bad += 1
            if dt > 1 / (2 * T * abs(z)) ** 2 + 1e-12 or dt > 1 + 1e-12: bad += 1
    report('A3', bad == 0, 'D_T(z) = sinc^2(Tz) kappa(z) and D_T <= min(1, 1/(2T||z||)^2): 3000 random (T, z)')

# ---------------------------------------------------------------------------------------------------- B
def part_B():
    """Lemmas 2 and 3: the resonant frequencies jM, from the definition of U on real digits and windows."""
    rng = random.Random(2)
    n2 = bad2 = 0; err2 = 0.0; n3 = bad3 = 0; eq3 = 0.0; err33 = 0.0
    for M in (1009, 2003, 3001):
        m = 3 * M; b = m + 1
        T = (E7(m) - 5) // 2
        xs3 = [3 * rng.randrange(1, M) for _ in range(4)] + [x for q, t, x in classdig3(M, ((1, 1), (1, 2), (2, 1)))][:3]
        xs1 = []
        while len(xs1) < 5:
            x = rng.randrange(1, m)
            if x % 3 and x % M: xs1.append(x)
        xs1 += L.class1_digits(M, 1, 1)[:1] + L.class1_digits(M, 2, 5)[:1]
        for x in xs3:
            y = 3 * pow(x // 3, 3, M) % M
            for k0 in (-T, T + 1, rng.randrange(-3 * T, 3 * T)):
                for j in range(1, 6):
                    u = abs(Uval(b, x, j * M, k0, T)); f = L.DT(T, j * y / M)
                    n2 += 1; err2 = max(err2, abs(u - f))
                    if abs(u - f) > 1e-9: bad2 += 1
        for x in xs1:
            X0 = pow(x, 3, m)
            for k0 in (-T, T + 1, rng.randrange(-3 * T, 3 * T)):
                for j in range(1, 6):
                    u = abs(Uval(b, x, j * M, k0, T)); n3 += 1
                    if j == 3:
                        f = L.DT(T, X0 / m); err33 = max(err33, abs(u - f))
                        if abs(u - f) > 1e-9: bad3 += 1
                        continue
                    # exact rational argument: t/3 + j X/(3m) mod 1
                    b1 = sum(L.DT(T, float(Fraction(t, 3) + Fraction((j * x ** 3) % (3 * m), 3 * m))) for t in range(3)) / sqrt(3)
                    rho = abs(L.cres(j * X0, m)) / m
                    b2 = (L.DT(T, rho / 3) + 18.0 / T ** 2) / sqrt(3)
                    if u > b1 + 1e-9 or b1 > b2 + 1e-9: bad3 += 1
                    eq3 = max(eq3, u / b1)
    report('B1', bad2 == 0, 'Lemma 2 (3 | x): |U(jM)| = D_T(j y/M), %d (digit, window, j) from the definition; largest error %.1e' % (n2, err2))
    report('B2', bad3 == 0, 'Lemma 3 (3 !| x): |U(jM)| <= 3^(-1/2) sum_t D_T(t/3 + jX/(3m)) <= 3^(-1/2)[D_T(rho_j/3) + 18/T^2] for j = 1,2,4,5 (largest |U|/first bound %.6f) and |U(3M)| = D_T(X0/m) (largest error %.1e); %d cases' % (eq3, err33, n3))

# ---------------------------------------------------------------------------------------------------- C
def resonant3(M, x, num, den):
    m = 3 * M; b = m + 1; T = (L.Eend(m, num, den) - 5) // 2
    y = 3 * pow(x // 3, 3, M) % M
    return sum(2 * L.Ftr(j * M / b) * L.DT(T, j * y / M) for j in range(1, 6))

def resonant1(M, x, num, den):
    """the bound R_1 of Lemma 6 (with the exact T): sum_j w_j r_j^(-1/2) [D_T(rho_p/r) + (r-1) r^2/T^2]."""
    m = 3 * M; b = m + 1; T = (L.Eend(m, num, den) - 5) // 2
    X0 = pow(x, 3, m); tot = 0.0
    for j in range(1, 6):
        p, r = L.pr(j)
        rho = abs(L.cres(p * X0, m)) / m
        tot += 2 * L.Ftr(j * M / b) / sqrt(r) * (L.DT(T, rho / r) + (r - 1) * r * r / T ** 2)
    return tot

def part_C():
    """Lemmas 5, 6 and Computation T: the lists at M0 = 3,700,000 and at M3 on real digits."""
    rng = random.Random(3)
    bad = 0; nlist = 0; nun = 0; worst_l = 0.0; worst_u3 = 0.0; worst_u1 = 0.0; ncls = 0; nrand = 0; badcls = 0
    for M0 in (L.M0_LIST, L.M3):
        thr3, t3 = L.table3(M0, AL); thr1, t1 = L.table1(M0, AL)
        set3 = {(q, t) for q, t, s in t3}; set1 = {(q, t) for q, t, s in t1}
        S3v = {(q, t): s for q, t, s in t3}; S1v = {(q, t): s for q, t, s in t1}
        Ms = [nextp(M0), nextp(int(1.37 * M0)), nextp(3 * M0), nextp(10 * M0)]
        for M in Ms:
            m = 3 * M
            e3 = L.Eexact(m, 3, NUM, DEN); e1 = L.Eexact(m, 1, NUM, DEN)
            T = (E7(m) - 5) // 2
            # listed classes: true resonant part <= S3 / S1
            for (q, t) in sorted(set3):
                for sg in (1, -1):
                    for x in L.class3_digits(M, q, sg * t):
                        r = resonant3(M, x, NUM, DEN); nlist += 1
                        worst_l = max(worst_l, r / S3v[(q, t)])
                        if r > S3v[(q, t)] + 1e-9: bad += 1
            for (q, t) in sorted(set1)[::3]:
                for sg in (1, -1):
                    for x in L.class1_digits(M, q, sg * t):
                        r = resonant1(M, x, NUM, DEN); nlist += 1
                        worst_l = max(worst_l, r / S1v[(q, t)])
                        if r > S1v[(q, t)] + 1e-9: bad += 1
            # unlisted classes with small parameters, and random digits: resonant + non-resonant < 1/2
            for q in range(1, 6):
                for t in range(1, 40):
                    if gcd(q, t) != 1 or (q, t) in set3: continue
                    for sg in (1, -1):
                        for x in L.class3_digits(M, q, sg * t)[:1]:
                            r = resonant3(M, x, NUM, DEN) + e3; nun += 1
                            worst_u3 = max(worst_u3, r)
                            if r >= 0.5: bad += 1
            for q in L.P4:
                for t in range(1, 260, 3 if M0 == L.M0_LIST else 1):
                    if gcd(q, t) != 1 or t % 3 == 0 or (q, t) in set1: continue
                    for x in L.class1_digits(M, q, t)[:1]:
                        r = resonant1(M, x, NUM, DEN) + e1; nun += 1
                        worst_u1 = max(worst_u1, r)
                        if r >= 0.5: bad += 1
            # the dichotomy on random digits: classify by the definition, then the conclusion of Proposition A
            for _ in range(1500):
                x = rng.randrange(1, m)
                if x % M == 0: continue
                nrand += 1
                if x % 3 == 0:
                    cl = L.classify(m, x, tcap3=int(L.BCUT / (1.5 * AL - 3 / M0)) + 1)
                    r = resonant3(M, x, NUM, DEN)
                    if cl[1] is not None and (cl[1], abs(cl[2])) in set3: ncls += 1
                    elif r + e3 >= 0.5: badcls += 1
                else:
                    cl = L.classify(m, x, tcap1=int(3 * L.BCUT / (AL / 2 - 3 / (3 * M0))) + 1)
                    r = resonant1(M, x, NUM, DEN)
                    if cl[1] is not None and (cl[1], abs(cl[2])) in set1: ncls += 1
                    elif r + e1 >= 0.5: badcls += 1
    report('C1', bad == 0, 'Computation T at M0 = 3,700,000 and M3, four primes each (up to 10 M0): every digit of a listed class has resonant part <= S3 / S1 (%d digits, largest ratio %.6f); digits of unlisted classes (q <= 5, small t, tau): resonant + exact non-resonant part < 1/2 (%d digits; largest %.4f for 3 | x, %.4f for 3 !| x)' % (nlist, worst_l, nun, worst_u3, worst_u1))
    report('C2', badcls == 0, 'Proposition A on %d random digits at these primes: outside the listed classes resonant + non-resonant < 1/2 (digits met inside a listed class: %d); failures %d' % (nrand, ncls, badcls))
    # Lemma 5/6 dichotomy itself: Z, the fraction a/q0, the bound (b)
    bad = 0; n = 0
    B = L.BCUT
    for M in (nextp(3700000), nextp(44184955)):
        m = 3 * M; b = m + 1; T = (E7(m) - 5) // 2
        xs = [x for q, t, x in classdig3(M, ((1, 3), (2, 1), (3, 2), (4, 1), (5, 2), (2, 9), (1, 30), (3, 40)))] + [3 * rng.randrange(1, M) for _ in range(300)]
        for x in xs:
            y = 3 * pow(x // 3, 3, M) % M; xi = Fraction(y, M)
            Z = [j for j in range(1, 6) if T * abs(L.cres(j * y, M)) <= B * M]
            R3 = sum(2 * L.Ftr(j * M / b) * L.DT(T, j * y / M) for j in range(1, 6)); n += 1
            if not Z:
                if R3 > sum(2 * L.Ftr(j * M / b) for j in range(1, 6)) / (4 * B * B) + 1e-8: bad += 1
                continue
            fr = {Fraction(round(j * xi), j) for j in Z}
            if len(fr) != 1: bad += 1; continue
            aq = fr.pop(); q0 = aq.denominator; a = aq.numerator
            t = q0 * y - M * a
            if t == 0 or gcd(q0, abs(t)) != 1 or any(j % q0 for j in Z) or abs(t) * T > M * B: bad += 1
            bnd = sum(2 * L.Ftr(i * q0 * M / b) * L.DT(T, i * t / M) for i in range(1, 5 // q0 + 1)) + sum(2 * L.Ftr(j * M / b) for j in range(1, 6) if j % q0) / (4 * B * B)
            if R3 > bnd + 1e-8: bad += 1
        xs = []
        for q, t in ((1, 7), (2, 5), (4, 13), (5, 2), (1, 200), (2, 301), (5, 22)):
            xs += L.class1_digits(M, q, t)
        while len(xs) < 320:
            x = rng.randrange(1, m)
            if x % 3 and x % M: xs.append(x)
        for x in xs:
            X0 = pow(x, 3, m); n += 1
            Z = [p for p in L.P4 if T * abs(L.cres(p * X0, m)) <= 3 * B * m]
            R1 = resonant1(M, x, NUM, DEN)
            tailc = lambda j: 2 * L.Ftr(j * M / b) / sqrt(L.pr(j)[1]) * (1 / (4 * B * B) + (L.pr(j)[1] - 1) * L.pr(j)[1] ** 2 / T ** 2)
            if not Z:
                if R1 > sum(tailc(j) for j in range(1, 6)) + 1e-8: bad += 1
                continue
            fr = {Fraction(round(Fraction(p * X0, m)), p) for p in Z}
            if len(fr) != 1: bad += 1; continue
            aq = fr.pop(); q0 = aq.denominator; a = aq.numerator
            tau = q0 * X0 - a * m
            if tau == 0 or q0 not in L.P4 or gcd(q0, abs(tau)) != 1 or tau % 3 == 0 or (tau - q0 * x) % 3 or any(p % q0 for p in Z): bad += 1
            bnd = 0.0
            for j in range(1, 6):
                p, r = L.pr(j)
                if p % q0 == 0:
                    bnd += 2 * L.Ftr(j * M / b) / sqrt(r) * (L.DT(T, (p // q0) * tau / (m * r)) + (r - 1) * r * r / T ** 2)
                else: bnd += tailc(j)
            if R1 > bnd + 1e-8: bad += 1
    report('C3', bad == 0, 'Lemmas 5, 6 (one fraction): on %d digits (class digits and random) the set Z of small frequencies comes from one fraction a/q0 in lowest terms, gcd(q0, t) = 1, tau = q0 x (mod 3), and the resonant part is below the bound (a)/(b); failures %d' % (n, bad))

# ---------------------------------------------------------------------------------------------------- E
def part_E():
    """Lemmas 1, 1', 2 (3 | x): digits modulo 3 and modulo M against the definitions."""
    rng = random.Random(5)
    bad = 0; n1 = 0; n2 = 0; nrule = 0
    for M in (20011, 100003, 1000003, 7875031):
        m = 3 * M; b = m + 1; E = E7(m)
        ds = classdig3(M, S2CL + S1CL + ((1, 1),))
        xs = [x for q, t, x in ds][:14] + [3 * rng.randrange(1, M) for _ in range(6)]
        for x in xs:
            dg = L.Dig3(M, x, E)
            sqL, cuL = L.low_digits(b, x, 40); sqH, cuH = L.high_digits(b, x, 40)
            for j in range(40):
                # definitions: low cube digit j is D(-j-1); high cube digit j+1 is D(j)
                z, cb, lam, D = dg.cube_form(-j - 1); n1 += 1
                if D != cuL[j] or D != L.cube_digit(b, x, -j - 1): bad += 1
                z, cb, lam, D = dg.cube_form(j); n1 += 1
                if D != cuH[j]: bad += 1
                if j >= 2:
                    if dg.sq_form('low', j)[1] != sqL[j]: bad += 1
                if j >= 1:
                    if dg.sq_form('high', j)[1] != sqH[j - 1]: bad += 1
            for _ in range(60):
                k = rng.randrange(-E, E + 1)
                z, cb, lam, D = dg.cube_form(k); n1 += 1
                if D != L.cube_digit(b, x, k): bad += 1
                iota = 3 * z + cb; gam = D - iota; nrule += 1
                if gam not in (0, 1): bad += 1
                if iota >= 3 * lam and gam != 1: bad += 1
                if iota <= 3 * lam - 4 and gam != 0: bad += 1
                p = rng.randrange(2, E)
                if dg.sq_form('low', p)[1] != L.sq_low(b, x, p) or dg.sq_form('high', p)[1] != L.sq_high(b, x, p): bad += 1
        # Lemma 2
        for q0, t, x in ds[:30]:
            dg = L.Dig3(M, x, E)
            a, tt = dg.cls(q0)
            for _ in range(5):
                k0 = rng.randrange(-E, E); eta0, rho0 = dg.eta_rho(k0); c0 = eta0 % 3
                for _ in range(5):
                    nn = rng.randrange(-E // q0, E // q0); k = k0 + q0 * nn
                    en = (rho0 + 3 * tt * nn) // M
                    eta, rho = dg.eta_rho(k); n2 += 1
                    if rho != rho0 + 3 * tt * nn - M * en or eta != eta0 + 3 * a * nn + en: bad += 1
                    Q = 3 * dg.y * (k * (k - 1) // 2) + dg.c * k + a * nn + eta0 // 3
                    z, cb, lam, D = dg.cube_form(k)
                    if (3 * Q + c0 + en) % (3 * M) != 3 * z + cb: bad += 1
                    zz = Q % M
                    if 2 <= zz <= M - 3 and -6 <= c0 + en <= 8 and 3 * zz + c0 + en != 3 * z + cb: bad += 1
    report('E', bad == 0, 'Lemmas 7, 7\', 8 (3 | x) at M = 20,011, 100,003, 1,000,003, 7,875,031: cube and square digit forms against the recurrences of [C12] (first 40 positions) and [N], [X5.1] (random positions): %d comparisons; the carry rule (c) at %d positions; the identities of Lemma 8 at %d (digit, base point, n); failures %d' % (n1, nrule, n2, bad))

# ---------------------------------------------------------------------------------------------------- F, G
def S2_fast(R):
    """sum_p w2(p) w3(u_p + shift) by running over the square window (the same number as lib13.S2_exact)."""
    M = R.M; tot = 0
    lo = R.p0 - R.T2 + 1
    u = (R.ub + lo * R.s) % M
    for p in range(lo, R.p0 + R.T2):
        dz = (u + R.shift - R.z0) % M
        if dz > M // 2: dz -= M
        if abs(dz) < R.T3: tot += (R.T3 - abs(dz)) * (R.T2 - abs(p - R.p0))
        u += R.s
        if u >= M: u -= M
    return tot

def rect_stats3(M, cls, num, den, rng, verify=True, need_ineq=False, profs=None, cap=None):
    """all digits of the classes cls at the prime M, both ends: the proof's rectangle, Lemma 3 on samples, every
    solution a real collision, Lemma R's inequality, Lemma 6 with the digit's own profile."""
    m = 3 * M; E = L.Eend(m, num, den); al = num / den
    st = dict(ends=0, norect=0, unmatched=0, sols=0, false=0, coll=0, badR=0, bad6=0, maxR=0.0, max6=0.0, cases=[0, 0, 0], minratio=9e9, noineq=0)
    percls = {}
    for q0, t, x in classdig3(M, cls):
        if x in (3, m - 3): continue
        if cap is not None:
            if percls.get((q0, abs(t)), 0) >= cap: continue
            percls[(q0, abs(t))] = percls.get((q0, abs(t)), 0) + 1
        dg = L.Dig3(M, x, E)
        ell = L.geomA3(q0, t, M, al)[0]
        for end in ('low', 'high'):
            st['ends'] += 1
            R, case = L.proof_rectangle3(dg, q0, end, ell)
            if R is None: st['norect'] += 1; continue
            st['cases'][case - 1] += 1
            if R.W > 1 - ell + 1e-12: st['norect'] += 1
            if not L.matched_ok3(dg, R, 30, rng): st['unmatched'] += 1
            C, nsol, badc, nexc, first = L.lemmaR_count(R, verify=verify)
            st['sols'] += nsol; st['false'] += badc; st['coll'] += 1 if first else 0
            S2 = S2_fast(R)
            if M < 60000 and S2 != L.S2_exact(R): st['badR'] += 1
            main = R.T1 * R.T1 * S2 / M; err = sqrt(M) * R.T1 * R.T2 * R.T3
            st['maxR'] = max(st['maxR'], abs(C - main) / err)
            if abs(C - main) > err: st['badR'] += 1
            Rc = profs[(q0, abs(t))][0] if profs else 40
            prof = L.nu_profile(M, dg.sp, Rc)
            eps = L.epsS_bound(M, R.T2, R.T3, prof)
            ideal = R.T2 ** 2 * R.T3 ** 2 / M
            st['max6'] = max(st['max6'], abs(S2 - ideal) / ideal / eps)
            if abs(S2 - ideal) > eps * ideal: st['bad6'] += 1
            if need_ineq:
                ratio = main / ((sqrt(M) + 8) * R.T1 * R.T2 * R.T3)
                st['minratio'] = min(st['minratio'], ratio)
                if ratio <= 1 or first is None: st['noineq'] += 1
    return st

def part_F():
    """Lemmas 3, 4, Proposition 5, Lemma 6 (3 | x) on real digits; KT-A for 3 | x."""
    rng = random.Random(6)
    tot = dict(ends=0, norect=0, unmatched=0, sols=0, false=0, coll=0, badR=0, bad6=0)
    cases = [0, 0, 0]; maxR = 0.0; max6 = 0.0; nb = 0
    Ms = [nextp(v) for v in (20000, 26000, 33000, 41000, 52000, 66000, 83000, 105000, 133000, 168000, 212000, 268000, 339000, 428000, 541000, 684000, 865000, 1093000, 1382000, 1747000)]
    for M in Ms:
        for cls, num, den in ((S2CL, NUM, DEN), (S1CL, L.BETA_NUM, L.BETA_DEN)):
            st = rect_stats3(M, cls, num, den, rng, cap=(None if M < 300000 else 1))
            for k in tot: tot[k] += st[k]
            for i in range(3): cases[i] += st['cases'][i]
            maxR = max(maxR, st['maxR']); max6 = max(max6, st['max6'])
        nb += 1
    ok = tot['norect'] == 0 and tot['unmatched'] == 0 and tot['false'] == 0 and tot['badR'] == 0 and tot['bad6'] == 0 and tot['ends'] > 400
    report('F', ok, 'Lemmas 9, 10, Proposition 11, Lemma 12 (3 | x; KT-A): %d primes M from %d to %d, classes of S2 at the bar 7/100 and of S at 13/100: %d digit-ends; the rectangle of the proof exists with the sizes T1, T2, T3 and W <= 1 - ell in all but %d (cases 1/2/3: %d/%d/%d); Lemma 9 fails at %d sampled points; %d solutions of the congruence, %d not real collisions; |count - main| <= sqrt(M) T1 T2 T3 violated %d times (largest ratio %.4f); Lemma 12 violated %d times (largest ratio %.4f)' % (
        nb, Ms[0], Ms[-1], tot['ends'], tot['norect'], cases[0], cases[1], cases[2], tot['unmatched'], tot['sols'], tot['false'], tot['badR'], maxR, tot['bad6'], max6))

def part_G():
    """Lemma 7 and Theorem A3 on real digits at primes above the thresholds."""
    rng = random.Random(7)
    # Lemma 7: profiles
    bad = 0; n = 0; nexc = 0
    for cl, MA, PR in ((S2CL, MA_S2, PROF_S2), (S1CL, MA_S1, PROF_S1)):
        for (q0, t) in cl:
            Rc, N = PR[(q0, t)]
            MI = L.MI3(q0, t, Rc, N)
            M = MI
            for _ in range(12):
                M = nextp(M + rng.randrange(0, MI // 3))
                for qq, tt, x in classdig3(M, ((q0, t),)):
                    dg = L.Dig3(M, x, 100)
                    prof = L.nu_profile(M, dg.sp, Rc); n += 1
                    if x in (3, 3 * M - 3):
                        nexc += 1
                        if prof[0] != 3: bad += 1
                        continue
                    if min(prof) < N: bad += 1
                    # the congruence q0^2 nu^3 = 3 r^3 t^2
                    for r in (1, 2, 7):
                        nu = L.cres(r * dg.sp, M)
                        if (q0 * q0 * nu ** 3 - 3 * r ** 3 * tt * tt) % M: bad += 1
    report('G1', bad == 0, 'Lemma 13 (3 | x): q0^2 nu^3 = 3 r^3 t^2 (mod M), and at 12 primes >= M_I per class every digit has |nu_M(r)| >= N for r <= R, except x = 3, m - 3 in (1; +-3) (met %d times, nu_M(1) = 3): %d digits, failures %d' % (nexc, n, bad))
    # Theorem A3 at primes >= M_A
    tot = dict(ends=0, norect=0, false=0, noineq=0, badR=0, bad6=0); minr = 9e9
    for cl, MA, PR, num, den in ((S2CL, MA_S2, PROF_S2, NUM, DEN), (S1CL, MA_S1, PROF_S1, L.BETA_NUM, L.BETA_DEN)):
        for (q0, t) in cl:
            M = MA[(q0, t)] - 1; got = 0
            while got < 1:
                M = nextp(M)
                if not L.class3_digits(M, q0, t) and not L.class3_digits(M, q0, -t): continue
                st = rect_stats3(M, ((q0, t),), num, den, rng, verify=True, need_ineq=True, profs=PR, cap=2)
                for k in tot: tot[k] += st[k]
                minr = min(minr, st['minratio']); got += 1
    ok = all(tot[k] == 0 for k in ('norect', 'false', 'noineq', 'badR', 'bad6')) and tot['ends'] >= 30
    report('G2', ok, 'Theorem A3 on real digits: the first prime above M_A with digits (at most two digits) for each of the 11 classes (bars 7/100 and 13/100), %d digit-ends: (T1^2/M) S2 > (sqrt(M) + 8) T1 T2 T3 and a real collision in every one (smallest ratio %.4f); no rectangle %d, false solutions %d, Lemma R violated %d, Lemma 12 (profile of the theorem) violated %d' % (
        tot['ends'], minr, tot['norect'], tot['false'], tot['badR'], tot['bad6']))
    # (*) at M_A and M_A - 1
    bad = 0
    for cl, MA, PR, al in ((S2CL, MA_S2, PROF_S2, AL), (S1CL, MA_S1, PROF_S1, L.BETA)):
        for (q0, t) in cl:
            Rc, N = PR[(q0, t)]
            if L.MA3(q0, t, Rc, N, al) != MA[(q0, t)]: bad += 1
            for Mz in (MA[(q0, t)], 3 * MA[(q0, t)], 10 ** 9, 10 ** 11):
                if not L.thrA3_holds(q0, t, Mz, Rc, N, al)[0]: bad += 1
    report('G3', bad == 0, '(*) holds at M_A (the least such M >= M_I) and on a grid above, for the 11 classes; failures %d' % bad)

# ---------------------------------------------------------------------------------------------------- H
def part_H():
    """3 !| x, classes (1; tau): Lemma 1_1 (digit forms), Lemmas 3_1, 4_1 (rectangles), counts; Theorem A1."""
    rng = random.Random(8)
    bad = 0; n = 0; nneg = 0
    for M in (20011, 100003, 1000003):
        m = 3 * M; b = m + 1; E = E7(m)
        xs = []
        for tau in (1, 2, 4, 5, 7, 8, 10, 13, 14, 22, 50):
            for sg in (1, -1): xs += L.class1_digits(M, 1, sg * tau)[:2]
        while len(xs) < 40:
            x = rng.randrange(1, m)
            if x % 3 and x % M: xs.append(x)
        for x in xs:
            dg = L.Dig1(M, x, E)
            if (x ** 3 - dg.tau) % m or abs(dg.tau) > m // 2: bad += 1
            for _ in range(60):
                k = rng.randrange(-E, E + 1)
                iota, lam, D = dg.cube_form(k); n += 1
                true = L.cube_digit(b, x, k)
                if D is None:
                    nneg += 1
                    if not (dg.tau < 0 and lam == m): bad += 1
                    continue
                if D != true: bad += 1
                gam = D - iota
                if iota >= lam + 1 and gam != 1: bad += 1
                if iota <= lam - 2 and gam != 0: bad += 1
                p = rng.randrange(2, E)
                if dg.sq_form('low', p)[1] != L.sq_low(b, x, p) or dg.sq_form('high', p)[1] != L.sq_high(b, x, p): bad += 1
    report('H1', bad == 0, 'Lemma 14 (3 !| x): X = P m + tau, the cube digit iota + gamma with the carry rule (gamma = 1 if iota >= Lambda + 1, 0 if iota <= Lambda - 2) and the square digit N + [N >= sigma*], against [N], [X5.1]: %d positions (positions with omega < 0: %d); failures %d' % (n, nneg, bad))
    # rectangles
    tot = dict(ends=0, norect=0, sols=0, false=0, coll=0, badR=0, bad6=0); maxR = 0.0; max6 = 0.0; cases = [0, 0, 0]
    Ms = [nextp(v) for v in (20000, 30000, 45000, 68000, 100000, 150000, 230000, 340000, 520000, 780000, 1170000, 1750000)]
    taus = [t for t in range(1, 23) if t % 3]
    for M in Ms:
        m = 3 * M; E = E7(m)
        for tau in (taus if M < 200000 else (1, 5, 10, 14, 22)):
            for sg in (1, -1):
                for x in L.class1_digits(M, 1, sg * tau)[:(3 if M < 200000 else 1)]:
                    if x in (1, 2, m - 1, m - 2): continue
                    dg = L.Dig1(M, x, E)
                    lam, lam3, Dt, gt = L.geomA1(tau, M, AL)
                    for end in ('low', 'high'):
                        tot['ends'] += 1
                        R, case = L.proof_rectangle1(dg, end, lam, lam3)
                        if R is None: tot['norect'] += 1; continue
                        cases[case - 1] += 1
                        C, nsol, badc, nexc, first = L.lemmaR_count1(R)
                        tot['sols'] += nsol; tot['false'] += badc; tot['coll'] += 1 if first else 0
                        S2 = S2_fast(R)
                        if M < 60000 and S2 != L.S2_exact(R): tot['badR'] += 1
                        main = R.T1 * R.T1 * S2 / M; err = sqrt(M) * R.T1 * R.T2 * R.T3
                        maxR = max(maxR, abs(C - main) / err)
                        if abs(C - main) > err: tot['badR'] += 1
                        prof = L.nu_profile(M, dg.sM, 60)
                        eps = L.epsS_bound(M, R.T2, R.T3, prof); ideal = R.T2 ** 2 * R.T3 ** 2 / M
                        max6 = max(max6, abs(S2 - ideal) / ideal / eps)
                        if abs(S2 - ideal) > eps * ideal: tot['bad6'] += 1
    ok = tot['norect'] == 0 and tot['false'] == 0 and tot['badR'] == 0 and tot['bad6'] == 0 and tot['ends'] > 300
    report('H2', ok, 'Lemmas 15, 16, Lemma R, Lemma 12 (3 !| x, classes (1; +-tau), |tau| <= 22; KT-A): %d primes M from %d to %d, %d digit-ends: the rectangle of the proof exists with its sizes in all but %d (cases %d/%d/%d); %d solutions of the congruence on the sublattices, %d not real collisions; Lemma R violated %d times (largest ratio %.4f); Lemma 12 violated %d times (largest ratio %.4f)' % (
        len(Ms), Ms[0], Ms[-1], tot['ends'], tot['norect'], cases[0], cases[1], cases[2], tot['sols'], tot['false'], tot['badR'], maxR, tot['bad6'], max6))
    # Theorem A1 at primes >= the thresholds
    pA = L.profile_A1(); n = 0; bad = 0; minr = 9e9; nprofbad = 0
    for tau in (1, 4, 10):
        Mth = L.Mexact1(tau)
        M = Mth - 1; got = 0
        while got < 1:
            M = nextp(M)
            ds = L.class1_digits(M, 1, tau) + L.class1_digits(M, 1, -tau)
            ds = [x for x in ds if x not in (1, 2, 3 * M - 1, 3 * M - 2)]
            if not ds: continue
            got += 1
            m = 3 * M; E = E7(m)
            lam, lam3, Dt, gt = L.geomA1(tau, Mth, AL)
            for x in ds[:1]:
                dg = L.Dig1(M, x, E)
                prof = L.nu_profile(M, dg.sM, L.R_A1)
                if min(prof) < L.N_A1: nprofbad += 1; continue
                for end in ('low', 'high'):
                    R, case = L.proof_rectangle1(dg, end, lam, lam3); n += 1
                    if R is None: bad += 1; continue
                    C, nsol, badc, nexc, first = L.lemmaR_count1(R)
                    S2 = S2_fast(R)
                    ratio = R.T1 * R.T1 * S2 / M / ((sqrt(M) + 8) * R.T1 * R.T2 * R.T3)
                    minr = min(minr, ratio)
                    if ratio <= 1 or first is None or badc: bad += 1
    report('H3', bad == 0 and n >= 6, 'Theorem A1 on real digits: one digit at the first prime above the threshold for tau = 1, 4, 10 (rectangle with the uniform lam, lam3 of the threshold): %d digit-ends, (T1^2/M) S2 > (sqrt(M) + 8) T1 T2 T3 and a real collision in every one (smallest ratio %.4f); digits skipped for their profile: %d; failures %d' % (n, minr, nprofbad, bad))

# ---------------------------------------------------------------------------------------------------- I
def part_I():
    """Lemma 8 (Hann window) and Lemma 9 / 9' (Lemma V) for m = 3M."""
    rng = random.Random(9)
    bad = 0; n = 0
    # (a) the closed form against direct summation
    for m in (3 * 1009, 3 * 2003):
        for ell in ((m - 1) // 2, (m + 1) // 2):
            for zeta in (0.0, 0.3, 1 / 3, 2 / 3, 1.0, 4 / 3, 5 / 3, 2.5, 7.0, -3.3, 12.5, 100.25):
                th0 = 0 if ell == (m + 1) // 2 else (m + 1) // 2
                S = sum(0.5 * (1 - cos(2 * pi * (a - th0) / ell)) * cmath.exp(-2j * pi * a * zeta / m) for a in range(th0, th0 + ell))
                S2 = sum((0.5 * (1 - cos(2 * pi * (a - th0) / ell))) ** 2 * cmath.exp(-2j * pi * a * zeta / m) for a in range(th0, th0 + ell))
                n += 2
                if abs(abs(S) / (ell / 2) - L.c_hann(zeta, m, ell)) > 1e-6: bad += 1
                if abs(abs(S2) / (3 * ell / 8) - L.c_hann2(zeta, m, ell)) > 1e-6: bad += 1
    report('I1', bad == 0, '[X10.8](a): the closed forms of the Hann transforms against direct summation, %d cases; failures %d' % (n, bad))
    # (b'), (c'), (d) at several m >= 1.6e7
    bad = 0; wc = 0.0; wc2 = 0.0; wt = 0.0; wt2 = 0.0
    for M in (5333347, 44184961, 400000009, 12000000097):
        m = 3 * M; b = m + 1
        for ell in ((m - 1) // 2, (m + 1) // 2):
            for j in range(6):
                jp = j * M / b
                for r in range(-28, 29):
                    d = L.c_hann(r - jp, m, ell) - L.hann_h((r - j / 3.0) / 2)
                    wc = max(wc, d)
                    if d > L.ETA_C: bad += 1
                for R0 in (12, 24):
                    ex = sum(L.c_hann(r - jp, m, ell) + L.c_hann(-r - jp, m, ell) for r in range(R0 + 1, 4000))
                    env = L.hann_env_tail(R0, j)
                    wt = max(wt, ex / env)
                    if ex > env: bad += 1
            for r in range(0, 25):
                d = L.c_hann2(r, m, ell) - L.hann2_h(r / 2.0)
                wc2 = max(wc2, d)
                if d > L.ETA_C: bad += 1
            ex = sum(2 * L.c_hann2(r, m, ell) for r in range(25, 3000))
            wt2 = max(wt2, ex / L.hann2_env_tail(24))
            if ex > L.hann2_env_tail(24): bad += 1
    report('I2', bad == 0, 'Lemma 17 (b\'), (c\'), (d) at M = 5,333,347 ... 1.2e10: c(r - j\') - h((r - j/3)/2) <= %.1e <= 3e-5 for |r| <= 28, c2(r) - h2(r/2) <= %.1e; exact tails (to 4000) at most %.3f of the envelope (c) and %.3f of (d); failures %d' % (wc, wc2, wt, wt2, bad))
    # Lemma 9 / 9' on real progressions
    R0 = L.R0_V; n = 0; bad = 0; worst = 0.0; worst3 = 0.0; nsmall = 0
    for M in (20011, 50021, 100003):
        m = 3 * M; b = m + 1; E = E7(m)
        Bd = L.VBound3(M, E, R0)
        T = Bd.T; theta = Bd.theta
        xs = set()
        for q, t in ((1, 1), (1, 7), (2, 5), (4, 13)):
            for sg in (1, -1): xs.update(L.class1_digits(M, q, sg * t)[:2])
        for base in (pow(2, -1, M), pow(3, -1, M), 2):
            for i in range(3):
                x = base + i * M
                if x % 3: xs.add(x); break
        while len(xs) < 14:
            x = rng.randrange(1, m)
            if x % 3 and x % M: xs.add(x)
        for x in sorted(xs):
            q2, s = divmod(x * x, m)
            prof = [abs(L.cres(r * (s % M), M)) for r in range(1, R0 + 1)]
            if min(prof) < 20: nsmall += 1
            for seq in ('a', 'b'):
                if seq == 'a': a0 = ((T + 1) * s - q2 - 1) % m; ell = m - theta; off = theta
                else: a0 = 0; ell = theta; off = 0
                vals = [(a0 + i * s) % m for i in range(T)]
                sel = [v for v in vals if (v >= theta) == (seq == 'a')]
                ph = [0.5 * (1 - cos(2 * pi * (v - off) / ell)) for v in sel]
                Z = sum(ph); Z2 = sum(p * p for p in ph)
                e0 = Bd.err(seq, 0, prof); e2 = Bd.err2(seq, prof)
                n += 2
                if abs(Z - T * ell / (2 * m)) > e0 * T * ell / (2 * m) + 1e-6: bad += 1
                if abs(Z2 - 3 * T * ell / (8 * m)) > e2 * 3 * T * ell / (8 * m) + 1e-6: bad += 1
                for j in range(1, 6):
                    S = sum(p * cmath.exp(-2j * pi * ((j * M * v) % b) / b) for p, v in zip(ph, sel))
                    if j == 3: bd = (Bd.c[seq, 3][0][0] + Bd.err(seq, 3, prof)) * T * ell / (2 * m)
                    else: bd = Bd.err(seq, j, prof) * T * ell / (2 * m)
                    n += 1
                    if j == 3: worst3 = max(worst3, abs(S) / bd)
                    else: worst = max(worst, abs(S) / bd)
                    if abs(S) > bd + 1e-6: bad += 1
    report('I3', bad == 0, '[X10.9] and Lemma 18 at M = 20,011, 50,021, 100,003 (m = 3M): 14 digits each (class digits, x = 1/2, 1/3, 2 mod M, random; %d with a relation |nu_M(r)| < 20), both windows: sum phi, sum phi^2 and the sums at jM, j = 1..5, against the bounds (%d comparisons); violations %d; largest |sum|/bound %.4f (3 !| j), %.4f (j = 3)' % (nsmall, n, bad, worst, worst3))

# ---------------------------------------------------------------------------------------------------- J
def part_J():
    """Theorem 1w (weighted certificate) on real long ends of small bases m = 3M: the full sum (1) is <= 0, the
    mass identity, the split identity y = A + a_i - b_j, and form (i)."""
    rng = random.Random(10)
    n = 0; bad = 0; worst_full = -9.0; worst_i = -9.0
    for M in (37, 41, 43, 47, 53, 59, 61, 67, 71, 73, 79, 83, 89, 97, 101):
        m = 3 * M; b = m + 1
        percap = 0
        for x in range(1, m):
            if x % M == 0: continue
            for end in ('low', 'high'):
                if percap >= 10: continue
                E = L.J_exact(b, x) if end == 'low' else L.K_exact(b, x)
                if E < 13: continue
                percap += 1
                T = (E - 5) // 2
                if T > M: continue
                q2, s = divmod(x * x, m)
                if s == 0: continue
                X = x ** 3; d = gcd(X, m)
                if end == 'low':
                    A = s + 1; a = [((T + 1 + i) * s - q2 - 1) % m for i in range(T)]; k0 = -T
                    sqdig = lambda p: L.sq_low(b, x, p); kc = T + 1
                else:
                    sq8, cu8 = L.high_digits(b, x, 8)
                    z2 = 0
                    while sq8[z2] == 0: z2 += 1
                    z3 = 0
                    while cu8[z3] == 0: z3 += 1
                    A = -s; a = [(q2 + (z2 + T + i) * s) % m for i in range(T)]; k0 = z3 + T - 1
                    sqdig = lambda p: L.sq_high(b, x, p); kc = z2 + T
                bb = [j * s % m for j in range(T)]
                if len(set(a)) < T or len(set(bb)) < T: bad += 1; continue
                for trial in range(2):
                    theta = sorted(a)[rng.randrange(T)] if trial else (m + 1) // 2
                    I = [i for i in range(T) if a[i] >= theta]; Jn = [j for j in range(T) if bb[j] < theta]
                    if not I or not Jn: continue
                    if trial == 0:
                        wa = [0.5 * (1 - cos(2 * pi * (a[i] - theta + 0.5) / (m - theta))) for i in I]
                        wb = [0.5 * (1 - cos(2 * pi * (bb[j] + 0.5) / theta)) for j in Jn]
                    else:
                        wa = [rng.random() + 0.05 for i in I]; wb = [rng.random() + 0.05 for j in Jn]
                    sa = sum(wa); sb = sum(wb)
                    al = [w / sa for w in wa]; be = [w / sb for w in wb]
                    na = sqrt(sum(w * w for w in al)); nb_ = sqrt(sum(w * w for w in be))
                    for _ in range(8):
                        ii = rng.randrange(len(I)); jj = rng.randrange(len(Jn))
                        if sqdig(kc + I[ii] - Jn[jj]) != (A + a[I[ii]] - bb[Jn[jj]]) % b: bad += 1
                    m3 = m ** 3
                    nums = [(X * ((k0 + kap) * (k0 + kap - 1) // 2) * m * m + X * (k0 + kap) * m + X) % m3 for kap in range(-T + 1, T)]
                    wT = [(T - abs(kap)) / T ** 2 for kap in range(-T + 1, T)]
                    full = 0.0; res = 0.0; mass = 0.0
                    for h in range(-2 * b + 1, 2 * b):
                        Fh = L.Ftr(h / b)
                        if Fh == 0: continue
                        P = sum(w * cmath.exp(-2j * pi * ((h * a[i]) % b) / b) for w, i in zip(al, I))
                        Q = sum(w * cmath.exp(-2j * pi * ((h * bb[j]) % b) / b) for w, j in zip(be, Jn))
                        V = cmath.exp(-2j * pi * ((h * A) % b) / b) * P * Q.conjugate()
                        U = sum(w * cmath.exp(2j * pi * ((h * nu) % m3) / m3) for w, nu in zip(wT, nums))
                        term = Fh * (cmath.exp(-1j * pi * h / b) * V * U).real
                        full += term
                        mass += Fh * abs(P) ** 2
                        if h % M == 0: res += term
                    rho = sqrt(m / d) / T
                    rhs = rho * (b * na * nb_ - 0.5) + pi * pi / (12 * b ** 3)
                    n += 1
                    worst_full = max(worst_full, full); worst_i = max(worst_i, res - rhs)
                    if full > 1e-9 or res > rhs + 1e-9 or abs(mass - b * na * na) > 1e-6 * b: bad += 1
    report('J', bad == 0 and n > 100, '[X10.1w] (Theorem 1w, hence (W3)) on real ends (m = 3M <= 303; ends >= 13; Hann weights and random weights with a random threshold): %d cases; the sum (1) <= 0 (largest %.2e), form (i) (largest left - right %.3f), mass identity, split identity; failures %d' % (n, worst_full, worst_i, bad))

# ---------------------------------------------------------------------------------------------------- K
def measured_W(M, x, end, R0=None):
    """the right side of (W) for the digit x (3 !| x) with the measured |P(jM)|, |Q(jM)|, norms and the bounds of
    Lemma 3 for |U(jM)| (exact D_T for j = 3): returns (total, resonant, nonres, max |P||Q| over 3 !| j, |P||Q|(m))."""
    m = 3 * M; b = m + 1; E = E7(m); T = (E - 5) // 2
    q2, s = divmod(x * x, m)
    theta = (m + 1) // 2
    if end == 'low': a0 = ((T + 1) * s - q2 - 1) % m
    else:
        sq8, cu8 = L.high_digits(b, x, 3)
        z2 = 0
        while sq8[z2] == 0: z2 += 1
        a0 = (q2 + (z2 + T) * s) % m
    la = m - theta; lb = theta
    sa = []; v = a0
    for i in range(T):
        if v >= theta: sa.append(v)
        v += s
        if v >= m: v -= m
    sb = []; v = 0
    for i in range(T):
        if v < theta: sb.append(v)
        v += s
        if v >= m: v -= m
    pa = [0.5 * (1 - cos(2 * pi * (v - theta) / la)) for v in sa]
    pb = [0.5 * (1 - cos(2 * pi * v / lb)) for v in sb]
    Za = sum(pa); Zb = sum(pb)
    na = sqrt(sum(p * p for p in pa)) / Za; nb_ = sqrt(sum(p * p for p in pb)) / Zb
    X0 = pow(x, 3, m)
    res = 0.0; mx = 0.0; pq3 = 0.0
    for j in range(1, 6):
        # exact reduction of j M v modulo b before the exponential
        P = abs(sum(p * cmath.exp(-2j * pi * ((j * M * v) % b) / b) for p, v in zip(pa, sa))) / Za
        Q = abs(sum(p * cmath.exp(-2j * pi * ((j * M * v) % b) / b) for p, v in zip(pb, sb))) / Zb
        if j == 3:
            U = L.DT(T, X0 / m); pq3 = P * Q
        else:
            rho = abs(L.cres(j * X0, m)) / m
            U = (L.DT(T, rho / 3) + 18.0 / T ** 2) / sqrt(3); mx = max(mx, P * Q)
        res += 2 * L.Ftr(j * M / b) * P * Q * U
    nonres = sqrt(m) / T * (b * na * nb_ - 0.5) + 3 * pi * pi / (4 * b ** 3)
    return res + nonres, res, nonres, mx, pq3

def part_K():
    """Theorem B: per-base bounds below the uniform ones; the right side of (W) with measured values (KT-B)."""
    prof = L.profile_V(); R0 = L.R0_V
    bad = 0; n = 0; worst = 0.0
    for M0 in (5333334, 10819336, L.M3):
        u = L.certU3(M0, AL, R0, prof)
        for M in (nextp(M0), nextp(2 * M0), nextp(13 * M0), nextp(400 * M0)):
            Bd = L.VBound3(M, E7(3 * M), R0)
            p = Bd.pieces(prof); n += 1
            for i in range(3):
                worst = max(worst, p[i] / u[i])
                if p[i] > u[i] + 1e-12: bad += 1
            if max(p[3], p[4]) > u[3] + 1e-12: bad += 1
            for tau in (1, 5, 10, 23, 44, 77, 401):
                if L.DT(Bd.T, tau / Bd.m) > L.DbarU(tau, M0, AL) + 1e-12: bad += 1
    report('K1', bad == 0, 'Theorem B: the bounds of [X10.9], Lemmas 17, 18 with exact transforms and exact T at 12 primes (5,333,347 ... 1.8e10) are below the uniform ones (largest ratio %.4f), and D_T(tau/m) <= Dbar(tau); failures %d' % (worst, bad))
    # measured right side of (W) at primes above M_B: digits without a relation, |tau| >= 23
    rng = random.Random(11); n = 0; bad = 0; wtot = 0.0; wpq = 0.0; wpq3 = 0.0; nrel = 0
    for M in (nextp(10819336), nextp(L.M3)):
        m = 3 * M
        xs = []
        for q, t in ((1, 23), (1, 25), (2, 5), (2, 1)):
            xs += (L.class1_digits(M, q, t) + L.class1_digits(M, q, -t))[:1]
        while len(xs) < 6:
            x = rng.randrange(1, m)
            if x % 3 and x % M: xs.append(x)
        if M > 2 * 10 ** 7: xs = xs[:1] + xs[4:5]
        for x in xs:
            sM = (x * x) % M
            pr_ = L.nu_profile(M, sM, R0)
            if any(pr_[r] < prof[r] for r in range(R0)): nrel += 1; continue
            tau = L.cres(pow(x, 3, m), m)
            if abs(tau) < 23: continue
            u = L.certU3(M, AL, R0, prof)
            for end in ('low', 'high'):
                tot, res, non, mx, pq3 = measured_W(M, x, end); n += 1
                wtot = max(wtot, tot); wpq = max(wpq, mx); wpq3 = max(wpq3, pq3)
                bound = u[0] + u[1] * L.DbarU(tau, M, AL) + u[2]
                if tot >= 0.5 or tot > bound + 1e-9: bad += 1
    report('K2', bad == 0 and n >= 10, 'Theorem B (KT-B): at the primes just above M_B = 10,819,336 and above M3, %d digit-ends (class digits (1; +-23), (1; +-25), (2; +-5), (2; +-1) and random digits with the profile, |tau| >= 23): the right side of (W) with the measured |P|, |Q| and norms is at most %.4f < 1/2 and below the uniform bound; largest measured |P||Q| at jM, 3 !| j: %.5f; at j = 3: %.4f; digits skipped for a relation: %d; failures %d' % (n, wtot, wpq, wpq3, nrel, bad))

# ---------------------------------------------------------------------------------------------------- L
def part_L():
    """Lemma E: the digits 3, m - 3, m - 2 (and 1, 2, m - 1 from the cited lemmas)."""
    bad = 0; n = 0; nex = 0; worst = [0.0] * 4
    M = 997
    rng = random.Random(12)
    Ms = []
    while M < 2500:
        M = nextp(M); Ms.append(M)
    while M < 4 * 10 ** 6:
        M = nextp(M + M // 9); Ms.append(M)
    Ms += [nextp(rng.randrange(10 ** 7, 10 ** 11)) for _ in range(40)]
    for M in Ms:
        m = 3 * M; b = m + 1; n += 1
        k, j, a = L.lemmaE_m2_high(m)
        if not (k >= 2 and j >= 2 and L.cube_digit(b, m - 2, k) == a == L.sq_high(b, m - 2, j)): bad += 1
        bnd = 4 * sqrt((m + 3) / 2) + 4; worst[0] = max(worst[0], (max(k + 5, j + 3) - 1) / bnd)
        k2, p, a2 = L.lemmaE_m2_low(m)
        if not (k2 <= -1 and p >= 2 and L.cube_digit(b, m - 2, k2) == a2 == L.sq_low(b, m - 2, p)): bad += 1
        bnd = 2 * sqrt((m - 3) / 2) + 2; worst[1] = max(worst[1], (max(-k2, p + 1) - 1) / bnd)
        k3, j3, a3 = L.lemmaE_m3_high(m)
        if not (k3 >= 2 and j3 >= 2 and L.cube_digit(b, m - 3, k3) == a3 == L.sq_high(b, m - 3, j3)): bad += 1
        bnd = 6 * sqrt(4 * m / 27 + 2) + 3; worst[2] = max(worst[2], (max(k3 + 5, j3 + 3) - 1) / bnd)
        k4, p4, a4 = L.lemmaE_m3_low(m)
        if not (k4 <= -1 and p4 >= 2 and L.cube_digit(b, m - 3, k4) == a4 == L.sq_low(b, m - 3, p4)): bad += 1
        bnd = 3 * sqrt(4 * m / 27) + 8; worst[3] = max(worst[3], (max(-k4, p4 + 1) - 1) / bnd)
        if max(worst) > 1: bad += 1
        if M < 60000:
            nex += 1
            for x, (kk, jj) in ((m - 2, (k, j)), (m - 3, (k3, j3))):
                if L.K_exact(b, x) > max(kk + 5, jj + 3) - 1: bad += 1
            for x, (kk, pp) in ((m - 2, (k2, p)), (m - 3, (k4, p4))):
                if L.J_exact(b, x) > max(-kk, pp + 1) - 1: bad += 1
            if L.K_exact(b, 3) != 7 or L.J_exact(b, 3) > 2: bad += 1
            if L.K_exact(b, 2) != 7 or L.J_exact(b, 2) > 1 or L.K_exact(b, 1) != 7 or L.J_exact(b, 1) != 0 or L.K_exact(b, m - 1) != 7 or L.J_exact(b, m - 1) > 1: bad += 1
    # the polynomial identities for x = 3
    for b in list(range(165, 3000)) + [10 ** 6 + 1, 3 * 10 ** 9 + 7]:
        m = b - 1
        if 9 * b ** 5 != m * m * (9 * b ** 3 + 18 * b ** 2 + 27 * b + 36) + (45 * b - 36) or not (0 <= 45 * b - 36 < m * m): bad += 1
        if 27 * b ** 4 != m ** 3 * (27 * b + 81) + (162 * b * b - 216 * b + 81) or not (0 <= 162 * b * b - 216 * b + 81 < m ** 3): bad += 1
    report('L', bad == 0, 'Lemma E: at %d primes M (every prime in [1000, 2500], then 2500 ... 4e6, and 40 random up to 1e11) the four exhibited collisions for x = m - 2 and x = m - 3 are equalities of exact digits inside the stated windows (largest end bound/stated bound: %.4f, %.4f, %.4f, %.4f); for M < 60,000 (%d primes) the exact ends of m - 2, m - 3, 3, 2, 1, m - 1 obey the lemma; the two identities for x = 3; failures %d' % (n, worst[0], worst[1], worst[2], worst[3], nex, bad))

# ---------------------------------------------------------------------------------------------------- M
def word_window_digits(b, a, c, u, v, p, lo, hi):
    """digits of n^p (p = 2, 3) of the word n = [a]^u [c]^v at the positions lo..hi (all between two consecutive
    exponents, at least p + 1 above the lower one), by Lemma 1 of XII-8."""
    m = b - 1; Lw = u + v; mp = m ** p
    if p == 2:
        Z = {0: c * c, v: -2 * c * (c - a), 2 * v: (c - a) ** 2, Lw: -2 * a * c, Lw + v: 2 * a * (c - a), 2 * Lw: a * a}
    else:
        Z = {}
        for e, z in ((0, -c ** 3), (v, 3 * c * c * (c - a)), (2 * v, -3 * c * (c - a) ** 2), (3 * v, (c - a) ** 3), (Lw, 3 * a * c * c),
                     (Lw + v, -6 * a * c * (c - a)), (Lw + 2 * v, 3 * a * (c - a) ** 2), (2 * Lw, -3 * a * a * c), (2 * Lw + v, 3 * a * a * (c - a)), (3 * Lw, a ** 3)):
            Z[e] = Z.get(e, 0) + z
    es = sorted(Z)
    assert all(not (lo <= e <= hi) for e in es) and lo - max(e for e in es if e < lo) >= p + 1
    above = [e for e in es if e > hi]
    S0 = sum(Z[e] for e in above); S1 = sum(Z[e] * e for e in above); S2 = sum(Z[e] * e * e for e in above)
    out = []
    for k in range(lo, hi + 1):
        k1 = k + 1
        st = S1 - k1 * S0
        st2 = S2 - 2 * k1 * S1 + k1 * k1 * S0
        rho = (S0 + m * st + m * m * ((st2 - st) // 2)) % mp
        out.append(b * rho // mp)
    return out

def word_digits_big(b, a, c, u, v, p):
    n = 0
    for _ in range(u): n = n * b + a
    for _ in range(v): n = n * b + c
    N = n ** p; out = []
    while N: out.append(N % b); N //= b
    return out

def Sdigits(M):
    out = []
    for t in range(1, L.TS + 1):
        for sg in (1, -1):
            for x in L.class3_digits(M, 1, sg * t): out.append((sg * t, x))
    return out

def part_M():
    """Theorem D: the cube test, the integrality (d_j(X7) >= 360 for generic pairs of S), the family a + c = m,
    exact Phi; the conclusion on words (KT-D)."""
    rng = random.Random(13)
    bad = 0
    cp = L.cube_pairs()
    if any(abs(a) != abs(c) for a, c in cp) or len(cp) != 4 * L.TS: bad += 1
    # the integer equation: solutions only eta + 2 j t_a = 3 j s t_a
    nsol = 0
    for ta in range(-L.TS, L.TS + 1):
        for tc in range(-L.TS, L.TS + 1):
            if not ta or not tc: continue
            for j in range(1, 6):
                for eta in range(-39, 40):
                    if 27 * j ** 3 * ta * ta * tc == (eta + 2 * j * ta) ** 3:
                        nsol += 1
                        if abs(tc) != abs(ta) or eta + 2 * j * ta != 3 * j * tc: bad += 1
    Ms = []
    M = L.M_D
    while len(Ms) < 14:
        M = nextp(M + rng.randrange(0, M // 2)); Ms.append(M)
    npairs = 0; nfam = 0; mind = 10 ** 18; maxg = 0.0; maxf = 0.0; ncong = 0
    bgen = L.boundD_generic(L.M_D)[0]; bfam = {t: L.boundD_family(L.M_D, t)[0] for t in range(1, L.TS + 1)}
    for M in Ms:
        m = 3 * M; b = m + 1; Lw = L.Lof(b)
        S = Sdigits(M)
        w0 = E7(m)
        for (ta, a) in S:
            ap = a // 3
            if (3 * ap ** 3 - ta) % M or (a ** 3 - 9 * ta) % (9 * M): bad += 1
            for (tc, c) in S:
                if a == c: continue
                X7 = 3 * a * a * c - 2 * a ** 3; X5 = a ** 3 + 3 * a * c * c - 6 * a * a * c; X3 = c ** 3 - 6 * a * c * c + 3 * a * a * c
                if a + c == m:
                    nfam += 1
                    if tc != -ta: bad += 1
                    if (X5 - 10 * a ** 3) % (3 * m) or (X3 + 10 * a ** 3) % (3 * m): bad += 1
                    for j in range(1, 6):
                        if L.d_j(X5, j, m) != 90 * j * abs(ta) or L.d_j(X3, j, m) != 90 * j * abs(ta): bad += 1
                    for i in range(8):
                        w = w0 + (Lw // 2 - w0) * i // 7
                        for (u, v, seg) in ((Lw - w, w, 'X5'), (w, Lw - w, 'X3')):
                            ph = L.Phi_exact(b, a, c, u, v, seg); maxf = max(maxf, ph / bfam[abs(ta)])
                            if ph >= 0.5 or ph > bfam[abs(ta)] + 1e-9: bad += 1
                else:
                    npairs += 1
                    dmin = min(L.d_j(X7, j, m) for j in range(1, 6)); mind = min(mind, dmin)
                    if dmin < L.H_D or X7 % M == 0: bad += 1
                    # the congruence of the proof
                    cpm = c // 3
                    for j in (1, 3, 5):
                        eta = L.cres(3 * j * ap * ap * (3 * cpm - 2 * ap), M); ncong += 1
                        if (27 * j ** 3 * ta * ta * tc - (eta + 2 * j * ta) ** 3) % M or L.d_j(X7, j, m) != 9 * abs(eta): bad += 1
                    if npairs % 7 == 0:
                        for i in range(8):
                            w = w0 + (Lw // 2 - w0) * i // 7
                            for (u, v) in ((Lw - w, w), (w, Lw - w)):
                                ph = L.Phi_exact(b, a, c, u, v, 'X7'); maxg = max(maxg, ph / bgen)
                                if ph >= 0.5 or ph > bgen + 1e-9: bad += 1
    report('M1', bad == 0 and npairs > 500, 'Theorem D: t_a^2 t_c is a cube only for |t_c| = |t_a| (|t| <= %d); the integer equation 27 j^3 t_a^2 t_c = (eta + 2 j t_a)^3 (j <= 5, |eta| <= 39) has only the %d solutions eta + 2 j t_a = 3 j t_c; at 14 primes from %d to %d: %d generic ordered pairs of S, least d_j(X7) = %d >= 360, the congruence of the proof and d_j = 9|eta| in %d cases, exact Phi at 8 splits x 2 orientations (every 7th pair) at most %.4f of the bound; %d pairs a + c = m: X5 = 10a^3, X3 = -10a^3 (mod 3m), d_j = 90 j |t|, exact Phi at most %.4f of the bound; failures %d' % (
        L.TS, nsol, Ms[0], Ms[-1], npairs, mind, ncong, maxg, nfam, maxf, bad))
    # words: the digit forms of XII-8 Lemma 1 on small words, then the two windows on words at M >= M_D
    bad = 0; ntest = 0
    for _ in range(40):
        b = rng.randrange(200, 600); m = b - 1; Lw = (b + 4) // 5
        if b % 5 == 1: continue
        a = rng.randrange(1, m + 1); c = rng.randrange(0, m + 1)
        if a == c: continue
        v = rng.randrange(10, Lw - 10); u = Lw - v
        for p in (2, 3):
            full = word_digits_big(b, a, c, u, v, p)
            for (lo, hi) in ((3, v - 1), (v + 4, min(2 * v, Lw) - 1), (2 * Lw + v + 4, 3 * Lw - 4) if p == 3 else (Lw + v + 3, 2 * Lw - 3)):
                if hi - lo < 2: continue
                try: ds = word_window_digits(b, a, c, u, v, p, lo, hi)
                except AssertionError: continue
                for i, k in enumerate(range(lo, hi + 1)):
                    if k < len(full):
                        ntest += 1
                        if ds[i] != full[k]: bad += 1
    M = nextp(L.M_D)
    while len(L.class3_digits(M, 1, 2)) < 1 or len(L.class3_digits(M, 1, 1)) < 1: M = nextp(M)
    m = 3 * M; b = m + 1; Lw = L.Lof(b)
    k3 = L.class3_digits(M, 1, 1) + L.class3_digits(M, 1, -1); c2 = L.class3_digits(M, 1, 2) + L.class3_digits(M, 1, -2)
    a0 = c2[0]
    pairs = [(a0, m - a0), (a0, k3[0]), (k3[-1], a0), (k3[0], m - k3[0])]
    nwords = 0; none = 0; mincommon = 10 ** 18; maxphi = 0.0
    wmin = E7(m)
    for a, c in pairs:
        for orient in (0, 1):
            w = wmin if orient == 0 else wmin + rng.randrange(0, 2000)
            u, v = (Lw - w, w) if orient == 0 else (w, Lw - w)
            W = Lw - w; T1 = (w - 3) // 2; T2 = (W - 3) // 2
            if a + c == m:
                seg = 'X5' if u >= v else 'X3'; lo = (Lw + v) if u >= v else 2 * v
            else:
                seg = 'X7'; lo = 2 * Lw if u >= v else Lw + 2 * v
            maxphi = max(maxphi, L.Phi_exact(b, a, c, u, v, seg))
            cube = word_window_digits(b, a, c, u, v, 3, lo + 4, lo + 2 * T1 + 2)
            if u >= v: sq = word_window_digits(b, a, c, u, v, 2, Lw + v + 3, Lw + v + 2 * T2 + 1)
            else: sq = word_window_digits(b, a, c, u, v, 2, 3, 2 * T2 + 1)
            common = len(set(cube) & set(sq)) + (len(sq) - len(set(sq)))
            nwords += 1; mincommon = min(mincommon, common)
            if common == 0: none += 1
    report('M2', bad == 0 and none == 0 and nwords >= 8 and ntest > 500, 'Theorem D on words (KT-D): XII-8 Lemma 1 digit forms against big integers on small words (%d digits, %d wrong); at M = %d, %d words (family a + c = m in (1; +-2) and in K3, (1; +-2) with K3 in both orders; two splits each, min(u, v) from ceil(7m/100)): Phi <= %.4f, and the square window of the longer run and the cube window of the designated segment share at least %d digit values (words with none: %d)' % (
        ntest, bad, M, nwords, maxphi, mincommon, none))

# ---------------------------------------------------------------------------------------------------- N
def part_N():
    """Computation X: the summaries; a sample of the integers refactored independently; completeness at random primes."""
    bad = 0
    try:
        s1 = open(os.path.join(HERE, 'exc.summary')).read(); s2 = open(os.path.join(HERE, 'exc_probe.summary')).read()
    except OSError:
        report('N1', False, 'exc.summary / exc_probe.summary missing (run compX.sh)'); return
    ok = ('MLOW = %d;' % L.M3) in s1 and 'digit-ends undecided 0 (U lines 0)' in s2 and ', wrong 0,' in s2 and 'PROBE-END seen' in s2 and 'exit status of the witness check: 0' in s2
    tl = [l for l in s1.split('\n') if l.startswith('T ')][0].split()
    xl = [l for l in s1.split('\n') if l.startswith('X lines')][0]
    report('N1', ok, 'Computation X summaries: threshold %d; %s integers, %s zeros, %s exceptional triples; %s; every digit-end decided, 0 wrong witnesses' % (L.M3, tl[2], tl[3], tl[4], xl.split(', FNV')[0]))
    # sample of exc.in lines: python factoring against exc3
    rng = random.Random(14)
    lines = [l.split() for l in open(os.path.join(HERE, 'exc.in')) if l.strip()]
    thr, t1 = L.table1(L.M3, AL); pall = L.profile_all()
    want = [[str(q), str(t), str(r), str(pall[r - 1])] for q, t, s in t1 for r in range(1, L.R_A1 + 1)]
    if lines != want: bad += 1
    samp = rng.sample(lines, 24)
    inp = ''.join(' '.join(l) + '\n' for l in samp)
    out = subprocess.run([os.path.join(HERE, 'exc3'), str(L.M3)], input=inp, capture_output=True, text=True)
    got = set()
    for l in out.stdout.split('\n'):
        f = l.split()
        if f and f[0] == 'X': got.add(tuple(map(int, f[1:])))
    # independent: for each (q0, tau, r, nu) decide by gcd with candidates: D has a prime factor P >= M3 iff D/c is such a prime for a c <= |D|/M3
    exp = set(); nint = 0
    for q0, tau, r, Nr in ((int(a), int(b_), int(c), int(d)) for a, b_, c, d in samp):
        for nu in range(-(Nr - 1), Nr):
            if nu == 0: continue
            D = abs(q0 * q0 * nu ** 3 - r ** 3 * tau * tau); nint += 1
            if D == 0: continue
            for c in range(1, D // L.M3 + 1):
                if D % c == 0 and L.isprime(D // c):
                    exp.add((q0, tau, r, nu, D // c)); break
    if exp != got: bad += 1
    report('N2', bad == 0, 'Computation X: exc.in is the list (class listed at M3) x (r <= 60) x P*_r; on 24 random lines (%d integers) the prime factors >= M3 found by exc3 (%d) equal those found by an independent search over the cofactors; failures %d' % (nint, len(got), bad))
    # completeness: the full output of exc3 against a direct enumeration of the class digits at 100 primes
    bad = 0; nd = 0; nviol = 0
    full = subprocess.run([os.path.join(HERE, 'exc3'), str(L.M3)], input=open(os.path.join(HERE, 'exc.in')).read(), capture_output=True, text=True).stdout
    byM = {}
    for l in full.split('\n'):
        f = l.split()
        if f and f[0] == 'X':
            q0, tau, r, nu, P = map(int, f[1:]); byM.setdefault(P, set()).add((q0, tau, r, nu))
    Ms = rng.sample(sorted(byM), 60) + [nextp(rng.randrange(L.M3, 3 * L.M3)) for _ in range(40)]
    for M in Ms:
        direct = set()
        for q, t, s_ in t1:
            for sg in (1, -1):
                for x in L.class1_digits(M, q, sg * t):
                    nd += 1
                    if x in (1, 2, 3 * M - 1, 3 * M - 2): continue
                    sM = x * x % M
                    for r in range(1, L.R_A1 + 1):
                        nu = L.cres(r * sM, M)
                        if abs(nu) < pall[r - 1]: direct.add((q, t, r, nu))
        nviol += len(direct)
        if direct != byM.get(M, set()): bad += 1
    report('N3', bad == 0 and nviol >= 60, 'Computation X, completeness: exc3 on the whole of exc.in gives %d primes; at 60 of them and at 40 random primes in [M3, 3 M3] the digits of the 32 listed classes (%d digits, by cube roots) were enumerated and their violations of P* computed directly: %d violations, the same set as the X lines at each prime (primes with a difference: %d)' % (len(byM), nd, nviol, bad))

# ---------------------------------------------------------------------------------------------------- P
def part_P():
    """The prober against the exact program (KT-P): bridge.c's sieve + recurrences (`ends rdig`) on the same digits."""
    rng = random.Random(15)
    Ms = [nextp(v) for v in (40000, 70000, 120000, 200000, 333400, 500000, 700000, 1000000, 1300000, 1700000, 2100000, 2500000,
                             2900000, 3300000, 3700000, 4000000, 4300000, 4600000, 4900000, 5100000, 5200000, 5250000, 5300000, 5320000)]
    Ms = [M for M in Ms if 3 * M + 1 <= 16000000]
    bad = 0; nd = 0; nund = 0; nlong = 0; summ = []
    for mode, num, den in (('t1small', 7, 100), ('t3s2', 7, 100), ('t3s1', 13, 100), ('k3', 7, 100)):
        inp = ''
        for M in Ms:
            cls = __import__('mkdig3').classes(mode, L.M0_LIST)
            ds = __import__('mkdig3').digits(M, cls)
            inp += '%d %d %s\n' % (3 * M + 1, len(ds), ' '.join(map(str, ds)))
        o1 = subprocess.run([os.path.join(HERE, 'probe3'), 'run', str(num), str(den)], input=inp, capture_output=True, text=True).stdout
        o2 = subprocess.run([os.path.join(HERE, 'ends'), 'rdig', str(num), str(den)], input=inp, capture_output=True, text=True).stdout
        U = set(); Lg = set(); S1 = {}; S2 = {}
        for l in o1.split('\n'):
            f = l.split()
            if not f: continue
            if f[0] == 'U': U.add((int(f[1]), int(f[2]), 'J' if f[3] == 'L' else 'K'))
            if f[0] == 'S': S1[int(f[1])] = dict(t.split('=') for t in f[2:])
        for l in o2.split('\n'):
            f = l.split()
            if not f: continue
            if f[0] == 'L': Lg.add((int(f[1]), int(f[2]), f[3]))
            if f[0] == 'S': S2[int(f[1])] = dict(t.split('=') for t in f[2:])
        if 'PROBE-END' not in o1 or 'RDIG-END' not in o2 or set(S1) != set(S2): bad += 1
        for bb in S1:
            if S1[bb]['C'] != S2[bb]['C'] or S1[bb]['n'] != S2[bb]['n'] or S1[bb]['chk'] != S2[bb]['chk']: bad += 1
            nd += int(S1[bb]['n'])
        # every long end (exact) must be undecided for the prober; in the classes of the theorems nothing is long
        if not Lg <= U: bad += 1
        if mode != 'k3' and (U or Lg): bad += 1
        nund += len(U); nlong += len(Lg)
        summ.append('%s at %d/%d: digits %d, prober undecided %d, exact long ends %d' % (mode, num, den, sum(int(S1[bb]['n']) for bb in S1), len(U), len(Lg)))
    report('P', bad == 0, 'the prober against bridge.c (`ends rdig`: sieve + definitional recurrences) on %d bases b = 3M + 1 from %d to %d: same cuts, digit counts and checksums; %s; every exact long end is undecided for the prober and, outside K3, there is none; failures %d' % (len(Ms), 3 * Ms[0] + 1, 3 * Ms[-1] + 1, '; '.join(summ), bad))

# ---------------------------------------------------------------------------------------------------- Q
def part_Q():
    """the numbers of thresholds.out used in the theorems, and the arithmetic of the assembly."""
    bad = 0
    try: th = open(os.path.join(HERE, 'thresholds.out')).read()
    except OSError: th = ''
    need = ['THRESHOLDS-END', 'M3 := max(M_T3, M_S1, M_D, M3(3 !| x)) = %d ' % L.M3, 'M_T3 := max over the classes [S2] = %d;' % L.M_T3,
            'M_D := %d.' % L.M_D, 'neither in S nor closed by Theorem A3 at M_T3: []', 'neither in S nor closed by Theorem A3 at M3  : []',
            'cubes among the |tau| of q0 = 1: [1, 8]']
    for s in need:
        if s not in th: bad += 1; print('   missing in thresholds.out:', s)
    # per-tau thresholds
    mx = 0
    for tau in range(1, L.TAU_SMALL + 1):
        if tau % 3 == 0: continue
        mx = max(mx, min(L.Mcert(tau), L.Mexact1(tau)))
    MB = max(L.Mcert(t) for t in (23, 24, 25, 26, 28, 29, 40, 41, 43))
    if max(mx, MB) != L.M3 or MB > 10819336: bad += 1
    # the assembly: L - ceil(7m/100) >= ceil(13m/100) - 1, and ceil(7m/100) - 1 + 13 < L etc.
    rng = random.Random(16); n = 0
    for _ in range(20000):
        m = 3 * rng.randrange(10 ** 3, 10 ** 12); b = m + 1; Lw = L.Lof(b); n += 1
        if Lw - E7(m) < E13(m) - 1: bad += 1
        if not (Lw - (E7(m) - 1) > Lw - E7(m)): bad += 1
        if m > 400 and not (7 < E7(m) - 1 and 7 <= Lw - E7(m)): bad += 1
        if 2 * (E7(m) - 1) >= Lw: bad += 1
    # Lemma 7-type integrality for 3 !| x: nu^3 = r^3 tau^2 only for tau = c^3
    for tau in range(1, 60):
        for r in range(1, 61):
            for nu in range(1, 200):
                if nu ** 3 == r ** 3 * tau * tau and round(tau ** (1 / 3)) ** 3 != tau: bad += 1
    for tau in range(1, 60, 2):
        for r in range(1, 61):
            for nu in range(1, 300):
                if 4 * nu ** 3 == r ** 3 * tau * tau: bad += 1
    report('Q', bad == 0, 'thresholds.out carries the numbers used (M3 = %d, M_T3 = %d, M_D = %d, coverage of the lists); M3 recomputed from the per-tau thresholds; L - ceil(7m/100) >= ceil(13m/100) - 1 and 2(ceil(7m/100) - 1) < L on %d random m = 3M; nu^3 = r^3 tau^2 forces tau a cube, 4 nu^3 = r^3 tau^2 has no solution with tau odd (ranges); failures %d' % (L.M3, L.M_T3, L.M_D, n, bad))

def main():
    parts = sys.argv[1] if len(sys.argv) > 1 else 'ABCEFGHIJKLMNPQ'
    t0 = time.time()
    table = dict(A=part_A, B=part_B, C=part_C, E=part_E, F=part_F, G=part_G, H=part_H, I=part_I, J=part_J, K=part_K, L=part_L, M=part_M, N=part_N, P=part_P, Q=part_Q)
    for p in parts:
        t1 = time.time()
        table[p]()
        print('    (part %s: %.0f s)' % (p, time.time() - t1)); sys.stdout.flush()
    print('CHECK %s   (%d failures: %s; %.0f s)' % ('PASSED' if not FAILS else 'FAILED', len(FAILS), ' '.join(FAILS), time.time() - t0))
    sys.exit(1 if FAILS else 0)

if __name__ == '__main__':
    main()
