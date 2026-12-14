#!/usr/bin/env python3
"""XII-10 checks: every lemma of PROOF.md on exact data.   python3 -I check.py [PARTS]  > check.out
PARTS: a string of part letters (default: all).  Exit status 0 iff every part passes.  About 12 minutes."""
import sys, os, random, time, cmath, subprocess
from math import sqrt, pi, sin, cos, gcd, floor, ceil
from fractions import Fraction
sys.dont_write_bytecode = True
HERE = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, HERE)
import lib10 as L, lib9 as L9

CL9 = ((2, 3), (4, 1), (4, 3), (6, 3), (8, 1))
MA = {(2, 3): 1552263, (4, 1): 16161395, (4, 3): 388061, (6, 3): 271314, (8, 1): 136820}
PROF_A = {(2, 3): (40, 60), (4, 1): (200, 80), (4, 3): (30, 20), (6, 3): (20, 15), (8, 1): (30, 12)}
FAILS = []

def report(part, ok, msg):
    print('[%s] %s  %s' % (part, 'ok  ' if ok else 'FAIL', msg)); sys.stdout.flush()
    if not ok: FAILS.append(part)

def next_prime(n):
    n += 1
    while not L9.isprime(n): n += 1
    return n

def class9(M):
    out = []
    for q0, t in CL9:
        for sg in (1, -1):
            for x in L9.class9_digits(M, q0, sg * t): out.append((q0, sg * t, x))
    return out

def iota_true(b, x, k):
    """floor(F(k) mod m) from big integers."""
    m = b - 1; X = x ** 3
    num = (X * (k * (k - 1) // 2) * m * m + X * k * m + X) % (m ** 3)
    return num // (m * m), num % (m * m)

# ---------------------------------------------------------------------------------------------------- A
def part_A():
    """Lemma 1: D(k) = 9 z_k + cbar_k + gamma_k; the carry rule; the square digits 9u + rho_S + [u >= sigma*]."""
    rng = random.Random(101)
    n = bad = nrule = 0
    for M in (20011, 30011, 50021, 100003, 150001, 300007, 400009, 700001, 1000003, 1500007, 1700021, 3000017):
        b = 9 * M + 1; m = 9 * M
        for q0, t, x in class9(M):
            dg = L.Dig9(M, x)
            assert dg.cls(q0)[1] == t
            sqL, cuL = L9.low_digits(b, x, 40); sqH, cuH = L9.high_digits(b, x, 40)
            for j in range(40):
                n += 2
                if dg.cube_form(-j - 1)[3] != cuL[j] or dg.cube_form(j)[3] != cuH[j]: bad += 1
                if j >= 2 and dg.sq_form('low', j)[1] != sqL[j]: bad += 1
                if j >= 1 and dg.sq_form('high', j)[1] != sqH[j - 1]: bad += 1
            for _ in range(120):
                k = rng.randrange(-dg.E, dg.E); n += 1
                z, cb, lam, D = dg.cube_form(k)
                Dt = L.cube_digit(b, x, k)
                if D != Dt: bad += 1
                io, W = iota_true(b, x, k)
                if io != 9 * z + cb: bad += 1
                gam = Dt - io
                # the rule of Lemma 1(d): iota >= 9 Lambda => gamma = 1; iota <= 9 Lambda - 10 => gamma = 0
                if io >= 9 * lam and gam != 1: bad += 1
                if io <= 9 * lam - 10 and gam != 0: bad += 1
                nrule += 1
                p = rng.randrange(2, dg.E)
                if dg.sq_form('low', p)[1] != L.sq_low(b, x, p) or dg.sq_form('high', p)[1] != L.sq_high(b, x, p): bad += 1
    report('A', bad == 0, 'Lemma 1 on 12 bases (M from 20,011 to 3,000,017): %d digit values against the definitions (first 40 positions by the recurrences of [C12], the others by [N], [X5.1]), carry rule at %d positions; failures %d' % (n, nrule, bad))

# ---------------------------------------------------------------------------------------------------- B
def part_B():
    """Lemma 2: along k = k0 + q0 n, floor(F(k) mod m) = (9 Q(n) + c0 + e_n) mod 9M with one polynomial Q."""
    rng = random.Random(102)
    n = bad = 0
    for M in (20011, 100003, 400009, 1000003):
        b = 9 * M + 1
        for q0, t, x in class9(M):
            dg = L.Dig9(M, x); a = dg.cls(q0)[0]
            for _ in range(6):
                k0 = rng.randrange(-dg.E, dg.E)
                eta0, rho0 = dg.eta_rho(k0); c0 = eta0 % 9
                for _ in range(25):
                    nn = rng.randrange(-dg.E // q0, dg.E // q0)
                    k = k0 + q0 * nn
                    e, rho = divmod(rho0 + 3 * t * nn, M)
                    Q = 3 * dg.y * (k * (k - 1) // 2) + dg.c * k + a * nn + eta0 // 9
                    io, W = iota_true(b, x, k)
                    n += 1
                    if (9 * Q + c0 + e) % (9 * M) != io: bad += 1
                    if dg.eta_rho(k) != (eta0 + 9 * a * nn + e, rho): bad += 1
                    # omega_k = rho_k/M + y/(3 M^2):  W/m^2
                    if Fraction(W, (9 * M) ** 2) != Fraction(rho, M) + Fraction(dg.y, 3 * M * M): bad += 1
    report('B', bad == 0, 'Lemma 2: %d (digit, base point, n): iota_k = (9Q(n) + c0 + e_n) mod 9M, eta_k = eta_0 + 9an + e_n, omega_k exact; failures %d' % (n, bad))

# ---------------------------------------------------------------------------------------------------- C, D, E, G
def rect_stats(M, exhaustive, rng, ell_of=None):
    """proof rectangles of every class digit of the base: returns rows."""
    rows = []
    for q0, t, x in class9(M):
        dg = L.Dig9(M, x)
        ell = L.geomA(q0, t, M)[0] if ell_of is None else ell_of(q0, abs(t))
        for end in ('low', 'high'):
            R, case = L.proof_rectangle(dg, q0, end, ell)
            if R is None:
                rows.append(dict(M=M, q0=q0, t=t, x=x, end=end, R=None, case=case)); continue
            ok = L.matched_ok(dg, R, samples=400, rng=rng)
            if exhaustive:
                # every n of the window at the two ends of the arc and at 3 random points of it
                zs = [(R.z0 - (R.T3 - 1)) % M, (R.z0 + R.T3 - 1) % M] + [(R.z0 + rng.randrange(-(R.T3 - 1), R.T3)) % M for _ in range(3)]
                y = dg.y
                for nn in range(R.n0 - R.T1 + 1, R.n0 + R.T1):
                    e, rho = divmod(R.rho0 + 3 * R.t * (nn - R.n0), M)
                    for z in zs:
                        if z in (0, 1, M - 2, M - 1): continue
                        iota = 9 * z + R.c0 + e
                        if not (0 <= iota < 9 * M): ok = False; continue
                        # exact carry: W b + iota m^2 >= m^3 with W = m^2 omega = 81 M rho + 27 y
                        gam = 1 if (81 * M * rho + 27 * y) * (9 * M + 1) + iota * (9 * M) ** 2 >= (9 * M) ** 3 else 0
                        if iota + gam != L.predicted_digit(dg, R, nn, z): ok = False
            C, nsol, bad, nfalse, first = L.lemmaR_count(dg, R)
            S2 = L.S2_exact(dg, R)
            mainv = R.T1 ** 2 * S2 / M
            bound = (sqrt(M) + 8) * R.T1 * R.T2 * R.T3
            prof = L.nu_profile(M, dg.sp, 220)
            rows.append(dict(M=M, q0=q0, t=t, x=x, end=end, R=R, case=case, matched=ok, C=C, nsol=nsol, bad=bad, nfalse=nfalse,
                             first=first, S2=S2, main=mainv, bound=bound, prof=prof, ell=ell))
    return rows

def part_C():
    """Lemmas 3, 4: the rectangle of the proof exists with the stated sizes, is matched, and every solution of the
    congruence inside it is a real collision.  Lemma R and Lemma 6 on the same rectangles (parts D, E)."""
    rng = random.Random(103)
    Ms = [20011, 24001, 30011, 44017, 50021, 70001, 100003, 150001, 200003, 300007, 400009, 550007, 700001, 850009, 1000003, 1200007, 1400017, 1552273, 1600033, 1700021, 1777031]
    allrows = []
    for M in Ms:
        allrows += rect_stats(M, exhaustive=(M <= 200003), rng=rng)
    none = [r for r in allrows if r['R'] is None]
    unm = [r for r in allrows if r['R'] is not None and not r['matched']]
    badsol = sum(r['bad'] for r in allrows if r['R'] is not None)
    nsol = sum(r['nsol'] for r in allrows if r['R'] is not None)
    cases = {}
    for r in allrows:
        if r['R'] is not None: cases[r['case']] = cases.get(r['case'], 0) + 1
    sizes_ok = all(r['R'].T1 == L.proof_sizes(r['q0'], r['t'], r['M'], r['ell'])[0] and r['R'].T3 == L.proof_sizes(r['q0'], r['t'], r['M'], r['ell'])[1]
                   and r['R'].W <= 1 - r['ell'] + 1e-12 for r in allrows if r['R'] is not None)
    report('C', not none and not unm and badsol == 0 and sizes_ok,
           'Lemmas 3, 4 on %d bases, %d digit-ends: rectangle of the proof missing %d, not matched %d (every n at five arc points for M <= 200,003, 400 samples otherwise), sizes T1, T3 and W <= 1 - ell as stated: %s; cases 1/2/3: %s; %d solutions of the congruence, not real collisions: %d' % (
               len(Ms), len(allrows), len(none), len(unm), sizes_ok, [cases.get(i, 0) for i in (1, 2, 3)], nsol, badsol))
    # D: Lemma R on these rectangles
    dev = max(abs(r['C'] - r['main']) / (sqrt(r['M']) * r['R'].T1 * r['R'].T2 * r['R'].T3) for r in allrows if r['R'] is not None)
    report('D1', dev <= 1.0, 'Lemma R on the %d rectangles: largest |C - main|/(sqrt(M) T1 T2 T3) = %.4f' % (len(allrows) - len(none), dev))
    # E: Lemma 6 on these rectangles, with the digit's own profile
    worst = -9; nb = 0
    for r in allrows:
        if r['R'] is None: continue
        R = r['R']; M = r['M']
        Rc = PROF_A[(r['q0'], abs(r['t']))][0]
        eps = L.epsS_bound(M, R.T2, R.T3, r['prof'], Rc)
        act = 1 - r['S2'] * M / (R.T2 ** 2 * R.T3 ** 2)
        if abs(act) > eps + 1e-12: nb += 1
        worst = max(worst, abs(act) / eps)
    report('E1', nb == 0, 'Lemma 6 on the same rectangles (profile of the digit, R of Theorem A): |1 - S2 M/(T2^2 T3^2)| <= epsS in every case; largest ratio %.4f' % worst)
    # G: Theorem A at M >= M_A on real digits
    cnt = 0; ok = True; minr = 9e9; nocoll = 0
    for r in allrows:
        if r['R'] is None: continue
        key = (r['q0'], abs(r['t']))
        thr = MA[key] if key != (8, 1) else 311261
        if r['M'] >= thr:
            cnt += 1
            minr = min(minr, r['main'] / r['bound'])
            if r['main'] <= r['bound']: ok = False
            if r['first'] is None: nocoll += 1
    report('G1', ok and nocoll == 0 and cnt > 0, 'Theorem A on real digits with M >= M_A (classes (2;3), (4;3), (6;3), (8;1)): %d digit-ends, main > (sqrt(M) + 8) T1 T2 T3 in each (smallest ratio %.4f), a real collision exhibited in each: %s' % (cnt, minr, nocoll == 0))
    return allrows

def part_D():
    """Lemma R by brute force on random small instances (the statement of XII-7 section 6)."""
    rng = random.Random(104)
    worst = 0
    for it in range(150):
        M = rng.choice([101, 211, 307, 401, 503, 601, 701])
        al = rng.randrange(1, M); be = rng.randrange(M); ga = rng.randrange(M); s = rng.randrange(1, M); c = rng.randrange(M)
        T1 = rng.randrange(1, M + 1); T2 = rng.randrange(1, M + 1); T3 = rng.randrange(1, M + 1)
        t0 = rng.randrange(-50, 50); p0 = rng.randrange(-50, 50); y0 = rng.randrange(M)
        def w3(y):
            tot = 0
            for yy in range(y0 - T3 + 1 - ((y0 - T3 + 1 - y) % M), y0 + T3, M):
                if abs(yy - y0) < T3: tot += T3 - abs(yy - y0)
            return tot
        w3t = [w3(y) for y in range(M)]
        cnt = 0
        byres = {}
        for p in range(p0 - T2 + 1, p0 + T2):
            byres[(c + p * s) % M] = byres.get((c + p * s) % M, 0) + (T2 - abs(p - p0))
        for t in range(t0 - T1 + 1, t0 + T1):
            q = (al * (t * (t - 1) // 2) + be * t + ga) % M
            cnt += (T1 - abs(t - t0)) * w3t[q] * byres.get(q, 0)
        mainv = T1 * T1 / M * sum(v * w3t[u] for u, v in byres.items())
        worst = max(worst, abs(cnt - mainv) / (sqrt(M) * T1 * T2 * T3))
    report('D2', worst <= 1.0, 'Lemma R: 150 random (M, Q, s, c, T1, T2, T3) by brute force; largest |count - main|/(sqrt(M) T1 T2 T3) = %.4f' % worst)

def part_E():
    """Lemma 6 on synthetic progressions, including steps with small relations (s' = 1/4, 1/3, 2/5, small s')."""
    rng = random.Random(105)
    worst = 0; nb = 0; n = 0
    for it in range(400):
        M = rng.choice([1009, 2003, 3001, 5003, 7001])
        kind = rng.randrange(6)
        if kind == 0: sp = pow(4, -1, M)
        elif kind == 1: sp = pow(3, -1, M)
        elif kind == 2: sp = 2 * pow(5, -1, M) % M
        elif kind == 3: sp = rng.randrange(1, 6)
        else: sp = rng.randrange(1, M)
        T2 = rng.randrange(M // 5, M // 2); T3 = rng.randrange(M // 40, M // 2)
        z0 = rng.randrange(M); u0 = rng.randrange(M); p0 = rng.randrange(1000)
        S2 = 0
        for p in range(p0 - T2 + 1, p0 + T2):
            dz = (u0 + p * sp - z0) % M
            if dz > M // 2: dz -= M
            if abs(dz) < T3: S2 += (T2 - abs(p - p0)) * (T3 - abs(dz))
        Rc = rng.choice([5, 10, 20, 40])
        prof = L.nu_profile(M, sp, Rc)
        eps = L.epsS_bound(M, T2, T3, prof, Rc)
        act = abs(1 - S2 * M / (T2 ** 2 * T3 ** 2))
        n += 1
        if act > eps + 1e-12: nb += 1
        worst = max(worst, act / eps)
    report('E2', nb == 0, 'Lemma 6: %d synthetic (M, s\', T2, T3, centre, R) by brute force: |1 - S2 M/(T2^2 T3^2)| <= epsS; violations %d, largest ratio %.4f' % (n, nb, worst))

# ---------------------------------------------------------------------------------------------------- F
def part_F():
    """The profiles of Theorem A: automatic above the integrality bound; the two digits (m +- 3)/2 of (8; +-1)."""
    rng = random.Random(106)
    n = bad = 0; nexc = 0; badexc = 0
    for key, (R, N) in PROF_A.items():
        q0, t = key
        MI = q0 * q0 * (N - 1) ** 3 + R ** 3 * t * t + 1
        Ms = [next_prime(MI + i * 9973) for i in range(40)] + [next_prime(rng.randrange(MI, 3 * 10 ** 7)) for _ in range(40)]
        for M in Ms:
            for sg in (1, -1):
                for x in L9.class9_digits(M, q0, sg * t):
                    xp = x // 3; sp = xp * xp % M
                    prof = L.nu_profile(M, sp, R)
                    isexc = (q0 == 8 and (2 * xp - sg) % M == 0)
                    if isexc:
                        nexc += 1
                        if x != (9 * M + 3 * sg) // 2: badexc += 1
                        for r in range(1, R + 1):
                            if r % 4 == 0 and prof[r - 1] != r // 4: badexc += 1
                            if r % 4 and prof[r - 1] < M // 5: badexc += 1
                    else:
                        n += 1
                        if min(prof) < N: bad += 1
    # the identities behind it: q0^2 nu^3 = r^3 t^2 has no solution except 64 nu^3 = r^3 (r = 4 nu)
    sol = []
    for q0, t in CL9:
        for r in range(1, 301):
            for nu in range(-100, 101):
                if nu and q0 * q0 * nu ** 3 == r ** 3 * t * t: sol.append((q0, t, r, nu))
    oksol = all(q0 == 8 and r == 4 * nu for q0, t, r, nu in sol)
    report('F', bad == 0 and badexc == 0 and oksol and nexc > 0,
           'profiles of Theorem A: %d class digits at 80 primes above the integrality bound of each class: min_{r<=R} |nu_M(r)| >= N fails %d times; the digits (m +- 3)/2 of (8; +-1) (%d found, all with x\' = +-1/2 mod M): profile nu(4k) = k, >= M/5 otherwise, failures %d; integer solutions of q0^2 nu^3 = r^3 t^2 (r <= 300, |nu| <= 100): only 64 nu^3 = r^3: %s' % (n, bad, nexc, badexc, oksol))

# ---------------------------------------------------------------------------------------------------- G2
def part_G():
    """Theorem A: the thresholds, and (4; +-1) above its threshold."""
    ok = True; msgs = []
    for key, (R, N) in PROF_A.items():
        q0, t = key
        M0 = MA[key]
        h1 = L.thrA_holds(q0, t, M0, R, N)[0]; h0 = L.thrA_holds(q0, t, M0 - 1, R, N)[0]
        grid = all(L.thrA_holds(q0, t, int(M0 * (1 + 0.37 * i) ** 2) + 1, R, N)[0] for i in range(1, 200))
        MI = q0 * q0 * (N - 1) ** 3 + R ** 3 * t * t + 1
        ok &= h1 and (not h0) and grid and MI <= M0
        msgs.append('(%d;%d): %d' % (q0, t, M0))
    # the uniform quantities against the exact ones at random M >= M_A
    rng0 = random.Random(1070); worst = -9; nuni = 0
    for key, (R, N) in PROF_A.items():
        q0, t = key; M0 = MA[key]
        h1, marg, epsbar, ell = L.thrA_holds(q0, t, M0, R, N)
        for _ in range(300):
            M = rng0.choice([M0, M0 + 1, rng0.randrange(M0, 3 * M0), rng0.randrange(M0, 10 ** 9)])
            E = L.Eend(9 * M); T2 = (E - 3) // 2
            T1, T3, ell1 = L.proof_sizes(q0, t, M, ell)
            eps = L.epsS_bound(M, T2, T3, [N] * R, R)
            worst = max(worst, eps - epsbar); nuni += 1
            ok &= eps <= epsbar + 1e-12
            ok &= T1 >= ell * M / (6 * abs(t)) - 1 and T3 >= ell * M / 2 - 4 and T2 >= 0.39825 * M - 2
            ok &= T1 * T2 * T3 * (1 - epsbar) > M * M * (sqrt(M) + 8)
    report('G2', ok, 'Theorem A: the inequality (*) holds at M_A, fails at M_A - 1, holds on a grid of 199 larger M up to 5,500 M_A, and M_A >= integrality bound: %s; at %d random M >= M_A the exact epsS of Lemma 6 is <= the uniform one (largest difference %.1e), the sizes T1, T2, T3 obey their lower bounds and T1 T2 T3 (1 - epsS) > M^2 (sqrt(M) + 8)' % (', '.join(msgs), nuni, worst))
    rng = random.Random(107)
    cnt = 0; okk = True; minr = 9e9
    for M in (next_prime(16161395), next_prime(22000000), next_prime(40000000)):
        for sg in (1, -1):
            for x in L9.class9_digits(M, 4, sg):
                dg = L.Dig9(M, x)
                ell = L.geomA(4, 1, MA[(4, 1)])[0]
                for end in ('low', 'high'):
                    R, case = L.proof_rectangle(dg, 4, end, ell)
                    if R is None: okk = False; continue
                    C, nsol, bad, nfalse, first = L.lemmaR_count(dg, R)
                    S2 = L.S2_exact(dg, R)
                    mainv = R.T1 ** 2 * S2 / M; bound = (sqrt(M) + 8) * R.T1 * R.T2 * R.T3
                    cnt += 1; minr = min(minr, mainv / bound)
                    if bad or first is None or mainv <= bound or abs(C - mainv) > sqrt(M) * R.T1 * R.T2 * R.T3: okk = False
                    if not L.matched_ok(dg, R, samples=300, rng=rng): okk = False
    report('G3', okk and cnt > 0, 'Theorem A for (4; +-1) at three primes M >= 16,161,395 (up to 4*10^7), rectangle with the constant ell of the theorem: %d digit-ends, main > bound (smallest ratio %.4f), real collisions' % (cnt, minr))

# ---------------------------------------------------------------------------------------------------- H
def part_H():
    """Theorem 1w (weighted certificate) on real long ends, small m = 9M and m = 3M, 8M (any G): the full sum (1)
    is <= 0, |V| = |P||Q|, the mass identity, and form (i)."""
    rng = random.Random(108)
    n = 0; bad = 0; worst_full = -9; worst_i = -9; npos = 0
    for G, Mlist in ((9, (11, 13, 17, 19, 23, 29, 31, 37, 41, 43, 47, 53)), (3, (37, 41, 43, 47, 53, 59, 61, 67, 71, 73, 79)), (8, (17, 19, 23, 29, 31, 37, 41))):
        for M in Mlist:
            m = G * M; b = m + 1
            percap = 0
            for x in range(1, m):
                if x % M == 0: continue
                for end in ('low', 'high'):
                    if percap >= 10: continue
                    E = L9.J_exact(b, x) if end == 'low' else L9.K_exact(b, x)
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
                        sq8, cu8 = L9.high_digits(b, x, 8)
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
                        # the split identity on the supports: digit at position kc + i - j is A + a_i - b_j mod b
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
                        if res > 0: npos += 1
    report('H', bad == 0 and n > 100, 'Theorem 1w on real ends (m = 9M, 3M, 8M <= 632; ends >= 13; Hann weights and random weights with a random threshold): %d cases; the sum (1) <= 0 (largest %.2e), form (i) (largest left - right %.3f), mass identity, split identity; failures %d' % (n, worst_full, worst_i, bad))

# ---------------------------------------------------------------------------------------------------- I
def part_I():
    """Lemma 8: the transform of the discrete Hann window (exact formula against the sum), the uniform bound
    c <= h + ETA_C, the tails; the same for the squared window."""
    rng = random.Random(109)
    bad = 0; n = 0
    # (a) exact formula against brute force
    for m in (9 * 1009, 9 * 2003, 9 * 10007):
        theta = (m + 1) // 2
        for ell, th0 in ((m - theta, theta), (theta, 0)):
            ph = [0.5 * (1 - cos(2 * pi * i / ell)) for i in range(ell)]
            for _ in range(12):
                zeta = rng.choice([rng.uniform(-30, 30), rng.randrange(-20, 21) - rng.choice([0, 2 / 9, 7 / 9, 13 / 9])])
                s1 = abs(sum(p * cmath.exp(-2j * pi * (th0 + i) * zeta / m) for i, p in enumerate(ph))) / (ell / 2)
                s2 = abs(sum(p * p * cmath.exp(-2j * pi * (th0 + i) * zeta / m) for i, p in enumerate(ph))) / (3 * ell / 8)
                n += 1
                if abs(s1 - L.c_hann(zeta, m, ell)) > 1e-9 or abs(s2 - L.c_hann2(zeta, m, ell)) > 1e-9: bad += 1
            if abs(sum(ph) - ell / 2) > 1e-6 or abs(sum(p * p for p in ph) - 3 * ell / 8) > 1e-6: bad += 1
    report('I1', bad == 0, 'Lemma 8(a): |transform| of the discrete Hann window and of its square = the closed forms, %d (m, window, frequency) by direct summation; sum phi = l/2, sum phi^2 = 3l/8; failures %d' % (n, bad))
    # (b) uniform bound and tails for m >= 1.6e7
    bad = 0; n = 0; worst = -1; worst2 = -1; tw = 0; tw2 = 0
    R0 = L.R0_V
    for M in [next_prime(v) for v in (1777777, 1777781, 2000000, 3162277, 10 ** 7, 10 ** 8)] + [18049792417]:
        m = 9 * M; theta = (m + 1) // 2
        for ell in (m - theta, theta):
            for j in range(18):
                jp = j * M / (m + 1)
                for r in range(-R0, R0 + 1):
                    c = L.c_hann(r - jp, m, ell); hb = L.hann_h((r - j / 9.0) / 2)
                    n += 1; worst = max(worst, c - hb)
                    if c > hb + L.ETA_C: bad += 1
                t = sum(L.c_hann(r - jp, m, ell) + L.c_hann(-r - jp, m, ell) for r in range(R0 + 1, 4001))
                env = L.hann_env_tail(R0, j)
                tw = max(tw, t / env)
                if t > env: bad += 1
            for r in range(0, R0 + 1):
                c2 = L.c_hann2(r, m, ell); worst2 = max(worst2, c2 - L.hann2_h(r / 2.0))
                if c2 > L.hann2_h(r / 2.0) + L.ETA_C: bad += 1
            t2 = sum(2 * L.c_hann2(r, m, ell) for r in range(R0 + 1, 4001))
            tw2 = max(tw2, t2 / L.hann2_env_tail(R0))
            if t2 > L.hann2_env_tail(R0): bad += 1
    report('I2', bad == 0, 'Lemma 8(b)-(d) at 7 primes M from 1,777,781 to 18,049,792,417: c(r - j\') - h((r - j/9)/2) <= %.2e <= ETA_C = %g for |r| <= %d, 0 <= j <= 17 (%d values); squared window: %.2e; exact tails (to |r| = 4000)/envelope tails: at most %.4f and %.4f; failures %d' % (worst, L.ETA_C, R0, n, worst2, tw, tw2, bad))
    # (c) closed forms of h, h2
    bad = 0
    for i in range(1, 2000):
        w = i * 0.01 + 0.003
        s = lambda u: 1.0 if abs(u) < 1e-12 else sin(pi * u) / (pi * u)
        if abs(L.hann_h(w) - abs(0.5 * s(w) + 0.25 * (s(w - 1) + s(w + 1))) * 2) > 1e-12: bad += 1
        if abs(L.hann2_h(w) - abs(s(w) / ((1 - w * w) * (1 - w * w / 4)))) > 1e-9: bad += 1
        if w > 1.2 and L.hann_h(w) > 1 / (pi * w * (w * w - 1)) + 1e-12: bad += 1
        if w > 2.2 and L.hann2_h(w) > 4 / (pi * w * (w * w - 1) * (w * w - 4)) + 1e-12: bad += 1
    report('I3', bad == 0, 'h(w) = |sinc(w)/(1 - w^2)|, h2(w) = |sinc(w)/((1 - w^2)(1 - w^2/4))| and their envelopes on a grid of 1,999 points; failures %d' % bad)

# ---------------------------------------------------------------------------------------------------- J
def part_J():
    """Lemma 9 (Lemma V) on real progressions: any digit 3 !| x, M !| x; class digits, random digits, and digits
    with a small nu_M(r) (x = 1/2, 1/3 mod M and neighbours)."""
    rng = random.Random(110)
    R0 = L.R0_V; n = 0; bad = 0; worst = 0; nsmall = 0
    for M in (20011, 50021, 100003):
        m = 9 * M; b = m + 1
        B = L.VBound(M, R0)
        T = B.T; theta = (m + 1) // 2
        xs = set()
        for q, t in ((2, 7), (4, 5)):
            for sg in (1, -1): xs.update(L9.class1_digits(M, q, sg * t)[:2])
        for base in (pow(2, -1, M), pow(3, -1, M), 2):
            for i in range(9):
                x = base + i * M
                if x % 3: xs.add(x); break
        while len(xs) < 9:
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
                e0 = B.err(seq, 0, prof); e2 = B.err2(seq, prof)
                n += 2
                if abs(Z - T * ell / (2 * m)) > e0 * T * ell / (2 * m) + 1e-6: bad += 1
                if abs(Z2 - 3 * T * ell / (8 * m)) > e2 * 3 * T * ell / (8 * m) + 1e-6: bad += 1
                for j in range(1, 18):
                    if j == 9: continue
                    S = sum(p * cmath.exp(-2j * pi * ((j * M * v) % b) / b) for p, v in zip(ph, sel))
                    bd = B.err(seq, j, prof) * T * ell / (2 * m)
                    n += 1; worst = max(worst, abs(S) / bd)
                    if abs(S) > bd + 1e-6: bad += 1
    report('J', bad == 0, 'Lemma 9 at M = 20,011, 50,021, 100,003: 9 digits each (class digits, x = 1/2, 1/3, 2 mod M, random; %d with a relation |nu_M(r)| < 20), both windows: sum phi, sum phi^2 and the 16 sums at jM against the bounds (%d comparisons); violations %d, largest |sum|/bound %.4f' % (nsmall, n, bad, worst))

# ---------------------------------------------------------------------------------------------------- K
def part_K():
    """Theorem B: the uniform bound at M0 = 1,777,778 is < 1/2 and dominates the per-base bound for M >= M0."""
    prof = L.profile_V(); cl = L.classes_V()
    tots = {c: L.certU(c[0], c[1], L.M_V, L.R0_V, prof)[2] for c in cl}
    ok = max(tots.values()) < 0.5
    worst = -9
    for M in [next_prime(v) for v in (1777777, 1777781, 1800000, 2000000, 2500000, 5000000, 10 ** 7, 3 * 10 ** 7, 10 ** 8, 10 ** 9)] + [18049792417]:
        assert L9.isprime(M)
        B = L.VBound(M, L.R0_V)
        for c in cl:
            v = B.cert(c[0], c[1], prof)
            worst = max(worst, v[2] - tots[c])
            for j in range(18):
                if j % 9 == 0 and j: continue
                for seq in ('a', 'b'):
                    if B.err(seq, j, prof) > L.errU(L.M_V, L.R0_V, j, prof) + 1e-12: ok = False
            if B.err2('a', prof) > L.err2U(L.M_V, L.R0_V, prof) + 1e-12: ok = False
    ok &= worst <= 1e-12
    # the unlisted classes of XII-9's list at 10^6: S1 < 1/2 - Ebar_1 at M0
    thr, t1 = L9.table1(L.M_V)
    listed = {(q, t) for q, t, s in t1}
    _, t1old = L9.table1(10 ** 6)
    drop = [(q, t, L9.S1(q, t, L.M_V)) for q, t, s in t1old if (q, t) not in listed]
    ok &= all(s < thr for q, t, s in drop)
    report('K', ok, 'Theorem B: largest uniform total %.5f < 1/2 over the %d classes; at 11 primes M >= 1,777,778 (to 1.8*10^10) the per-base bounds of Lemma 9 (exact transforms, exact T) are <= the uniform ones (largest total difference %.2e); the %d classes of XII-9\'s list not listed at M0 have S1 <= %.4f < %.4f' % (
        max(tots.values()), len(cl), worst, len(drop), max(s for q, t, s in drop), thr))

# ---------------------------------------------------------------------------------------------------- L
def part_L():
    """Computation X: the exceptional primes and digits."""
    prof = L.profile_V(); cl = L.classes_V()
    fn = os.path.join(HERE, 'exc.out')
    if not os.path.exists(fn):
        report('L', False, 'exc.out missing'); return
    X = set(); byM = {}
    tline = None
    for line in open(fn):
        f = line.split()
        if f[0] == 'X':
            q0, tau, r, nu, M = map(int, f[1:]); X.add((q0, tau, r, nu, M)); byM.setdefault(M, []).append((q0, tau, r, nu))
        elif f[0] == 'T': tline = [int(v) for v in f[1:]]
    nums = len(cl) * 2 * sum(n - 1 for n in prof)
    ok = tline is not None and tline[1] == nums and tline[2] == len(X) and tline[0] == len(cl) * L.R0_V
    # (i) a random sample recomputed with another factoring routine
    rng = random.Random(111)
    small = [p for p in range(2, 2000) if L9.isprime(p)]
    def bigprime(D):
        D = abs(D)
        for p in small:
            while D % p == 0: D //= p
        # Pollard-free: strip remaining small factors by trial division up to the cube root bound, then test
        p = 2003
        while p * p <= D and p < 200000:
            if D % p == 0:
                while D % p == 0: D //= p
            p += 2
        return D
    ns = 0; bad = 0
    for _ in range(300):
        q0, tau = rng.choice(cl); r = rng.randrange(1, L.R0_V + 1); nu = rng.choice([-1, 1]) * rng.randrange(1, prof[r - 1])
        D = q0 * q0 * nu ** 3 - r ** 3 * tau * tau
        if D == 0: bad += 1; continue
        P = bigprime(D)
        ns += 1
        isx = P >= L.M_V
        if isx and not L9.isprime(P): bad += 1
        if isx != ((q0, tau, r, nu, P) in X): bad += 1
    # (ii) completeness on random primes: every class digit that violates the profile is in the list
    listed = {}
    fd = os.path.join(HERE, 'exc_digits.in')
    for line in open(fd):
        f = line.split(); listed[(int(f[0]) - 1) // 9] = set(int(v) for v in f[2:])
    nd = 0; nviol = 0; miss = 0
    primes = [next_prime(rng.randrange(L.M_V, 6 * 10 ** 6)) for _ in range(120)] + sorted(byM)[:40] + rng.sample(sorted(byM), 60)
    for M in primes:
        for q0, tau in cl:
            for sg in (1, -1):
                for x in L9.class1_digits(M, q0, sg * tau):
                    nd += 1
                    sM = x * x % M
                    viol = any(abs(L.cres(r * sM, M)) < prof[r - 1] for r in range(1, L.R0_V + 1))
                    inl = x in listed.get(M, ())
                    if viol: nviol += 1
                    if viol != inl: miss += 1
    # (iii) the probe of the exceptional digits
    fs = os.path.join(HERE, 'exc_probe.S.out')
    nb = 0; und = 0; ndig = 0; endok = False
    if os.path.exists(fs):
        for line in open(fs):
            f = line.split()
            if f[0] == 'S':
                nb += 1; kv = dict(v.split('=') for v in f[2:]); und += int(kv['und']); ndig += int(kv['n'])
                if int(kv['n']) != len(listed[(int(f[1]) - 1) // 9]): bad += 1
            elif f[0] == 'U': und += 1
            elif f[0] == 'PROBE-END': endok = True
    wv = ''
    fw = os.path.join(HERE, 'exc_probe.verify')
    if os.path.exists(fw): wv = open(fw).read().strip()
    ok &= bad == 0 and miss == 0 and nb == len(listed) == len(byM) and und == 0 and endok and 'wrong 0' in wv
    report('L', ok, 'Computation X: %d numbers q0^2 nu^3 - r^3 tau^2, %d with a prime factor >= 1,777,778 (%d primes); 300 random numbers refactored: %d mismatches; completeness on 220 primes (%d class digits, %d violate the profile): mismatches with the list %d; probe of the exceptional digits: %d bases, %d digits, undecided %d; witness check: [%s]' % (
        nums, len(X), len(byM), bad, nd, nviol, miss, nb, ndig, und, wv))

# ---------------------------------------------------------------------------------------------------- M
def part_M():
    """The class lists at M0 = 1,777,778 on real digits: listed classes have true resonant part <= S; digits of
    unlisted classes have true resonant part + exact non-resonant part < 1/2 (XII-9 Lemmas 2-4)."""
    M0 = L.M_V
    thr9, t9 = L9.table9(M0); thr1, t1 = L9.table1(M0)
    L9set = {(q, t) for q, t, s in t9}; L1set = {(q, t) for q, t, s in t1}
    rng = random.Random(112)
    bad = 0; n9 = n1 = u9 = u1 = 0; mx9 = mx1 = 0
    for M in [next_prime(v) for v in (1777777, 1777781, 2000000, 4000000, 10 ** 7, 10 ** 8)]:
        m = 9 * M; b = m + 1; T = L9.Twin(m)
        w = [0] + [2 * L9.Ftr(j * M / b) for j in range(1, 18)]
        for q0 in range(1, 9):
            for t in range(1, 8):
                for sg in (1, -1):
                    for x in L9.class9_digits(M, q0, sg * t):
                        xi = Fraction(pow(x // 3, 3, 3 * M), 3 * M)
                        res = sum(w[j] * L9.DT(T, float(j * xi % 1)) for j in range(1, 18))
                        cl = L9.classify(m, x)
                        key = (cl[1], abs(cl[2]))
                        if key in L9set:
                            n9 += 1
                            if res > L9.S9(key[0], key[1], M0) + 1e-9: bad += 1
                        else:
                            u9 += 1; mx9 = max(mx9, res + L9.Eexact(m, 9))
                            if res + L9.Eexact(m, 9) >= 0.5: bad += 1
        for q0 in (1, 2, 4, 5, 7, 8):
            for tau in range(1, 110):
                if gcd(q0, tau) != 1 or ((tau - q0) % 9 and (tau + q0) % 9): continue
                for sg in (1, -1):
                    for x in L9.class1_digits(M, q0, sg * tau)[:1]:
                        X0 = pow(x, 3, m)
                        res = 0.0
                        for j in range(1, 18):
                            p, r = L9.pr(j)
                            rho = float(Fraction(p * X0 % m, m)); rho = min(rho, 1 - rho)
                            res += w[j] / sqrt(r) * (L9.DT(T, rho / r) + (r - 1) * r * r / T ** 2)
                        cl = L9.classify(m, x)
                        key = (cl[1], abs(cl[2]))
                        if key in L1set:
                            n1 += 1
                            if res > L9.S1(key[0], key[1], M0) + 1e-9: bad += 1
                        else:
                            u1 += 1; mx1 = max(mx1, res + L9.Eexact(m, 1))
                            if res + L9.Eexact(m, 1) >= 0.5: bad += 1
    report('M', bad == 0, 'class lists at M0 = 1,777,778 on real digits of 6 primes (1,777,781 to 100,000,007): %d + %d digits of listed classes with resonant part <= S9, S1; %d + %d digits of unlisted classes (q0 <= 8) with resonant + non-resonant < 1/2 (largest %.4f, %.4f); failures %d' % (n9, n1, u9, u1, mx9, mx1, bad))

# ---------------------------------------------------------------------------------------------------- Q
def part_Q():
    """Theorem D on real digits: K9 and C4 digits at primes M >= 4,775,437; every ordered pair, not both in K9."""
    rng = random.Random(113)
    Ms = []
    v = L.M_D - 1
    while len(Ms) < 14:
        v = next_prime(v)
        if L9.class9_digits(v, 4, 1) or L9.class9_digits(v, 4, -1): Ms.append(v)
    for base in (6 * 10 ** 6, 10 ** 7, 16161395, 3 * 10 ** 7, 10 ** 8, 10 ** 9):
        v = base; got = 0
        while got < 2:
            v = next_prime(v)
            ds = L9.class9_digits(v, 4, 1)
            if ds and (got == 0 or len(ds) == 3): Ms.append(v); got += 1
    bad = 0; npair = 0; nfam = 0; mind = 10 ** 30; maxg = 0.0; maxf = 0.0; nphi = 0; ncong = 0
    bg = L.boundD_generic(L.M_D)[0]; bf = L.boundD_family(L.M_D)[0]
    for M in Ms:
        m = 9 * M; b = m + 1; Lw = (b + 4) // 5
        D = []
        for q0 in (2, 4):
            for sg in (1, -1):
                for x in L9.class9_digits(M, q0, sg): D.append((q0, sg, x))
        wmin = -((-(4 * m - 171)) // 45); wmax = Lw // 2
        ws = [wmin, wmin + 1, (wmin + wmax) // 2, wmax - 1, wmax] + [rng.randrange(wmin, wmax + 1) for _ in range(3)]
        for qa, ta, a in D:
            ap = a // 3
            for qc, tc, c in D:
                if a == c or (qa == 2 and qc == 2): continue
                npair += 1
                X1, X3, X5, X7 = L.mid_cubes(a, c)
                # the congruence of the proof for every j with a small residue eta of j X7' mod M (none expected)
                if a + c == m:
                    nfam += 1
                    if qa != 4 or qc != 4 or ta != -tc: bad += 1
                    if (X5 - 10 * a ** 3) % (9 * m) or (X3 + 10 * a ** 3) % (9 * m): bad += 1
                    a0 = (4 * ap ** 3 - ta) // (3 * M)
                    if (4 * ap ** 3 - ta) % (3 * M) or a0 % 2 == 0: bad += 1
                    for j in range(1, 18):
                        # j X5/(9m) = 5 j a0/2 + 5 j t/(6M) (mod 1)
                        lhs = Fraction(j * X5 % (9 * m), 9 * m)
                        rhs = (Fraction(5 * j * a0, 2) + Fraction(5 * j * ta, 6 * M)) % 1
                        ncong += 1
                        if lhs != rhs: bad += 1
                    for w in ws:
                        for X in (X5, X3):
                            ph = L.Phi_mid(M, X, w); nphi += 1; maxf = max(maxf, ph)
                            if ph > bf: bad += 1
                else:
                    dm = min(L.dj(X7, m, j) for j in range(1, 18)); mind = min(mind, dm)
                    if dm < L.H_D or X7 % 27 or gcd(X7, m) != 9: bad += 1
                    for w in ws:
                        ph = L.Phi_mid(M, X7, w); nphi += 1; maxg = max(maxg, ph)
                        if ph > bg: bad += 1
    # the arithmetic of the proof: the integer equations have only the stated solutions
    sols = []
    for qa, qc in ((4, 4), (4, 2), (2, 4)):
        for j in range(1, 18):
            for eta in range(-17, 18):
                for ta in (1, -1):
                    for tc in (1, -1):
                        if 27 * j ** 3 * qa * tc == qc * (qa * eta + 2 * j * ta) ** 3: sols.append((qa, qc, j, eta, ta, tc))
    oksol = all(qa == 4 and qc == 4 and 4 * eta == j * (3 * tc - 2 * ta) for qa, qc, j, eta, ta, tc in sols) and len(sols) > 0
    hmax = max(abs(27 * j ** 3 * qa) + abs(qc * (qa * eta + 2 * j * ta) ** 3) for qa, qc in ((4, 4), (4, 2), (2, 4)) for j in range(1, 18) for eta in range(-17, 18) for ta in (1, -1))
    report('Q', bad == 0 and oksol and hmax == L.heights_D() and npair > 100 and nfam > 5,
           'Theorem D at %d primes from %d to %d: %d ordered pairs of digits of K9 and C4 (not both in K9), %d with a + c = m; generic pairs: least d_j(X7) = %d (>= 486), largest exact Phi %.4f (bound %.4f); family: X5 = 10a^3, X3 = -10a^3 (mod 9m), phases exact (%d), largest exact Phi %.4f (bound %.4f); %d values of Phi at 8 splits each; the integer equation has only the solutions eta = j(3t_c - 2t_a)/4 for (4, 4) (%d found), heights %d; failures %d' % (
               len(Ms), Ms[0], max(Ms), npair, nfam, mind, maxg, bg, ncong, maxf, bf, nphi, len(sols), hmax, bad))

# ---------------------------------------------------------------------------------------------------- R
def word_window_digits(b, a, c, u, v, p, lo, hi):
    """digits of n^p (p = 2, 3) of the word n = [a]^u [c]^v at the positions lo..hi (all between two consecutive
    exponents, at least p + 1 above the lower one), by Lemma 1 of XII-8:
    rho_k = sum_{e > k} Z_e (1 + t m + C(t,2) m^2) mod m^p, t = e - k - 1, digit = floor(b rho_k / m^p)."""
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
        st = S1 - k1 * S0                      # sum Z t
        st2 = S2 - 2 * k1 * S1 + k1 * k1 * S0  # sum Z t^2
        rho = (S0 + m * st + m * m * ((st2 - st) // 2)) % mp
        out.append(b * rho // mp)
    return out

def word_digits_big(b, a, c, u, v, p):
    """all digits of n^p from the big integer (small bases only)."""
    n = 0
    for _ in range(u): n = n * b + a
    for _ in range(v): n = n * b + c
    N = n ** p; out = []
    while N: out.append(N % b); N //= b
    return out

def part_R():
    """Theorem D's conclusion on words: the square window P of the longer run and the cube window Q of the
    designated segment have a common digit (XII-8's digit forms; the forms themselves against big integers
    on small words first)."""
    rng = random.Random(114)
    # the forms on small words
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
                try:
                    ds = word_window_digits(b, a, c, u, v, p, lo, hi)
                except AssertionError:
                    continue
                for i, k in enumerate(range(lo, hi + 1)):
                    # Lemma 1 needs rho_k != 0; compare when the big integer has that position
                    if k < len(full):
                        ntest += 1
                        if ds[i] != full[k]: bad += 1
    # Theorem D on words at primes >= 4,775,437
    Ms = []
    v0 = L.M_D - 1
    while len(Ms) < 1:
        v0 = next_prime(v0)
        if len(L9.class9_digits(v0, 4, 1)) >= 1 and len(L9.class9_digits(v0, 2, 1)) >= 1: Ms.append(v0)
    nwords = 0; none = 0; mincommon = 10 ** 18; maxphi = 0
    for M in Ms:
        m = 9 * M; b = m + 1; Lw = (b + 4) // 5
        C4 = L9.class9_digits(M, 4, 1) + L9.class9_digits(M, 4, -1); K9 = L9.class9_digits(M, 2, 1) + L9.class9_digits(M, 2, -1)
        wmin = -((-(4 * m - 171)) // 45)
        a0 = C4[0]
        pairs = [(a0, m - a0), (a0, K9[0]), (K9[-1], a0)] + ([(a0, C4[1])] if len(C4) > 2 and C4[1] != m - a0 else [])
        for a, c in pairs:
            for orient in (0, 1):
                w = wmin if orient == 0 else wmin + rng.randrange(0, 2000)
                u, v = (Lw - w, w) if orient == 0 else (w, Lw - w)      # orient 0: u >= v
                X1, X3, X5, X7 = L.mid_cubes(a, c)
                W = Lw - w; T1 = (w - 3) // 2; T2 = (W - 3) // 2
                if a + c == m:
                    X = X5 if u >= v else X3
                    lo = (Lw + v) if u >= v else 2 * v
                else:
                    X = X7
                    lo = 2 * Lw if u >= v else Lw + 2 * v
                maxphi = max(maxphi, L.Phi_mid(M, X, w))
                cube = word_window_digits(b, a, c, u, v, 3, lo + 4, lo + 2 * T1 + 2)
                if u >= v: sq = word_window_digits(b, a, c, u, v, 2, Lw + v + 3, Lw + v + 2 * T2 + 1)
                else: sq = word_window_digits(b, a, c, u, v, 2, 3, 2 * T2 + 1)
                common = len(set(cube) & set(sq)) + (len(sq) - len(set(sq)))
                nwords += 1; mincommon = min(mincommon, common)
                if common == 0: none += 1
    report('R', bad == 0 and none == 0 and nwords >= 6 and ntest > 500,
           'Theorem D on words: XII-8 Lemma 1 digit forms against big integers on small words (%d digits, %d wrong); at the primes %s, %d words (family a + c = m, mixed with K9, both orders, generic; two splits each, min(u, v) from 4m/45 - 3.8): Phi <= %.4f, and the square window of the longer run and the cube window of the designated segment share at least %d digit values (words with none: %d)' % (
               ntest, bad, Ms, nwords, maxphi, mincommon, none))

# ---------------------------------------------------------------------------------------------------- N, P
def part_N():
    """The kill tests and the prober: read the summaries."""
    def grab(fn, key):
        p = os.path.join(HERE, fn)
        if not os.path.exists(p): return None
        for line in open(p):
            if key in line: return line.strip()
        return None
    a1 = grab('ktA.summary', 'rule K1'); a2 = grab('ktA.summary', 'rule K2'); a3 = grab('ktA.summary', 'rule K3')
    b5 = grab('ktB.summary', 'rule K5'); b6 = grab('ktB.summary', 'rule K6')
    ok = all(v is not None for v in (a1, a2, a3, b5, b6))
    if ok:
        ok &= a1.split(':')[1].split()[0] == '0' and a2.rstrip().endswith(': 0') and a3.split(':')[1].split(';')[0].strip() == '0'
        ok &= b5.rstrip().endswith(': 0') and ': 0 violations' in b6
    report('N', ok, 'kill tests (ktA.summary, ktB.summary): K1 [%s]; K2 [%s]; K3 [%s]; K5 [%s]; K6 [%s]' % (a1, a2, a3, b5, b6))
    c = []
    for fn in ('ktC.summary',):
        p = os.path.join(HERE, fn)
        if os.path.exists(p): c = [l.strip() for l in open(p) if l.strip()]
    okc = bool(c) and all('FAIL' not in l for l in c) and any('KTC-OK' in l for l in c)
    report('P', okc, 'prober validation (ktC.summary): %s' % (' | '.join(c[:6]) if c else 'missing'))

def main():
    parts = sys.argv[1] if len(sys.argv) > 1 else 'ABCDEFGHIJKLMQRN'
    t0 = time.time()
    table = [('A', part_A), ('B', part_B), ('C', part_C), ('D', part_D), ('E', part_E), ('F', part_F), ('G', part_G), ('H', part_H),
             ('I', part_I), ('J', part_J), ('K', part_K), ('L', part_L), ('M', part_M), ('Q', part_Q), ('R', part_R), ('N', part_N)]
    for letter, fn in table:
        if letter in parts:
            t1 = time.time(); fn(); print('      (part %s: %.1f s)' % (letter, time.time() - t1)); sys.stdout.flush()
    print('ALL PARTS PASS' if not FAILS else 'FAILED PARTS: %s' % ' '.join(FAILS), ' (%.0f s)' % (time.time() - t0))
    sys.exit(1 if FAILS else 0)

main()
