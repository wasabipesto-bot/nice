"""XII-7 check: exact / double-precision tests of every lemma of PROOF.md and of the conclusions.
Run:  nice -n 19 timeout 300 python3 -I check.py > check.out      (exit 0 only if every part passes)
Standard library only.  Parts are lettered as in PROOF.md.
"""
import sys
sys.dont_write_bytecode = True
import os, time, random, cmath
from math import sqrt, pi, sin, cos, gcd, floor, ceil
from collections import defaultdict
HERE = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, HERE)
from lib7 import *
import lib7

random.seed(20261213)
T0 = time.time()
FAIL = []


def report(part, ok, msg):
    print('[%s] %s  %s   (t=%.1fs)' % (part, 'PASS' if ok else 'FAIL', msg, time.time() - T0))
    sys.stdout.flush()
    if not ok:
        FAIL.append(part)


def e1(z):
    return cmath.exp(2j * pi * z)


def cen(v, mod):
    v %= mod
    return v - mod if 2 * v > mod else v


# =============================================================== A. facts about F
ok = True; worst = 0.0
for b in list(range(3, 400)) + [10 ** k for k in range(3, 9)]:
    if not (4 * Fhat(1 - 1.0 / b) <= 1 + 2.0 / b + 1e-15):
        ok = False
    if b > 2000:
        continue                                 # F(2 - a) ~ a^3 is below double precision of the formula for tiny a
    for a in (1.0 / b, 2.0 / b):
        if a <= 1:
            lhs = Fhat(2 - a); rhs = pi * pi * a ** 3 / 24
            if lhs > rhs + 1e-15:
                ok = False
ok = ok and abs(Fhat(0) - 0.5) < 1e-15 and abs(Fhat(1) - 0.25) < 1e-15
report('A', ok, 'F(0)=1/2, 4F(1-1/b) <= 1+2/b (b = 3..399 and 10^3..10^8), F(2-a) <= pi^2 a^3/24 for a = 1/b, 2/b (b = 3..399, 1000)')


# =============================================================== B. Poisson identity (2)
def res_fourier(b, M, phi, y):
    """sum over h in MZ, |h| < 2b, of (1/b) F(h/b) e(h (phi - (y+1/2)/b))   (real)"""
    tot = 0.0; j = 0
    while j * M < 2 * b:
        h = j * M
        t = Fhat(h / b) * cos(2 * pi * h * (phi - (y + 0.5) / b))
        tot += t if j == 0 else 2 * t
        j += 1
    return tot / b


def res_physical(b, M, W, Z=60.0):
    """sum over n of f(W - n b/M), truncated to |argument| <= Z"""
    lam = b / M
    n0 = int(round(W / lam)); R = int(Z / lam) + 2
    return sum(f_minorant(W - n * lam) for n in range(n0 - R, n0 + R + 1))


ok = True; worst = 0.0
for _ in range(300):
    M = random.choice([2, 3, 5, 7, 11, 13, 31, 101, 257, 1009])
    G = random.randint(1, 12)
    m = G * M; b = m + 1
    phi = random.random(); y = random.randrange(0, b)
    lhs = res_fourier(b, M, phi, y)
    rhs = res_physical(b, M, b * phi - y - 0.5, Z=150.0) / M
    worst = max(worst, abs(lhs - rhs))
ok = worst < 1e-7
report('B', ok, 'Poisson identity (2), 300 random (b, M, phi, y): max error %.2e' % worst)


# =============================================================== C/D. Theorem 1 and Corollary P1 on real ends
def low_digits(b, c, n):
    c2 = c * c; c3 = c2 * c; k2 = k3 = 0; S = []; C = []
    for j in range(n):
        t = c2 * (j + 1) + k2; S.append(t % b); k2 = t // b
        t = c3 * ((j + 1) * (j + 2) // 2) + k3; C.append(t % b); k3 = t // b
    return S, C


def end_setup(b, x, which, E):
    """Windows of [X5.2] with exact digits (from carries / long division) and the closed forms of [X5.1]."""
    m = b - 1; X = x ** 3; q2, s = divmod(x * x, m); T = (E - 5) // 2
    assert T >= 1
    if which == 'J':
        A = s + 1
        lfun = lambda p: (p * s - q2 - 1) % m
        kc = T + 1; k0 = -T
        S, C = low_digits(b, x, 2 * T + 2)
        sq_true = lambda p: S[p]
        cu_true = lambda k: C[-k - 1]
    else:
        A = (-s) % b
        lfun = lambda p: (q2 + p * s) % m
        Sd, Cd = high_digits(b, x, 2 * T + 6, 2 * T + 6)
        z2 = 0
        while Sd[z2] == 0: z2 += 1
        z3 = 0
        while Cd[z3] == 0: z3 += 1
        kc = z2 + T; k0 = z3 + T - 1
        sq_true = lambda p: Sd[p - 1]
        cu_true = lambda k: Cd[k]
    P = list(range(kc - T + 1, kc + T)); Q = list(range(k0 - T + 1, k0 + T))
    ysq = {}
    for p in P:
        y = (A + lfun(p)) % b
        assert y == sq_true(p), ('square digit form', b, x, which, p)
        ysq[p] = y
    m3 = m ** 3
    Nk = {}; dcu = {}
    for k in Q:
        N = cube_phase_num(m, X, k); Nk[k] = N
        D = (b * N) // m3
        assert D == cu_true(k), ('cube digit form', b, x, which, k)
        dcu[k] = D
    allv = list(ysq.values()) + list(dcu.values())
    assert len(set(allv)) == len(allv), ('window not collision-free', b, x, which)
    # median split [X5.4]
    a = [lfun(kc + i) for i in range(T)]; bb = [(j * s) % m for j in range(T)]
    n2 = (T + 1) // 2
    ia = sorted(range(T), key=lambda i: a[i]); jb = sorted(range(T), key=lambda j: bb[j])
    if a[ia[T - n2]] >= bb[jb[n2 - 1]]:
        I = ia[T - n2:]; J = jb[:n2]; eps = 0
    else:
        I = ia[:n2]; J = jb[T - n2:]; eps = 1
    for i in I:
        for j in J:
            assert (A + eps * m + a[i] - bb[j]) % b == ysq[kc + i - j], 'median split'
            assert 0 <= a[i] - bb[j] + eps * m < m
    v = defaultdict(float)
    for i in I:
        for j in J:
            v[kc + i - j] += 1.0 / (n2 * n2)
    return dict(b=b, m=m, x=x, X=X, s=s, q2=q2, T=T, A=A, lfun=lfun, kc=kc, k0=k0, P=P, Q=Q, ysq=ysq, Nk=Nk, dcu=dcu,
                a=a, bb=bb, I=I, J=J, eps=eps, n2=n2, v=dict(v))


def fourier_data(D):
    """V(h), U(h) for 0 <= h <= 2b-1 (|h| < 2b)."""
    b, m, T, n2 = D['b'], D['m'], D['T'], D['n2']
    m3 = m ** 3
    eb = [e1(j / b) for j in range(b)]
    aI = [D['a'][i] for i in D['I']]; bJ = [D['bb'][j] for j in D['J']]
    w = [(T - abs(k)) / (T * T) for k in range(-T + 1, T)]
    Ns = [D['Nk'][D['k0'] + k] for k in range(-T + 1, T)]
    Vs = []; Us = []
    c0 = D['A'] + D['eps'] * m
    for h in range(2 * b):
        Ph = sum(eb[(-h * ai) % b] for ai in aI) / n2
        Qh = sum(eb[(-h * bj) % b] for bj in bJ) / n2
        Vs.append(eb[(-h * c0) % b] * Ph * Qh.conjugate())
        Us.append(sum(wk * e1(((h * N) % m3) / m3) for wk, N in zip(w, Ns)))
    return Vs, Us


def phig(t, g, Z=60.0):
    """Phi_g(t) = sum_n f(t - 1/2 - n g)."""
    n0 = int(round((t - 0.5) / g)); R = int(Z / g) + 2
    return sum(f_minorant(t - 0.5 - n * g) for n in range(n0 - R, n0 + R + 1))


CASES = [  # (b, x, end type, E) : real ends from PUSH24/XII5/enum_101_30001.out; M = largest prime factor of m
    (509, 506, 'K', 70), (1102, 72, 'J', 159), (532, 42, 'K', 62), (696, 380, 'K', 75), (555, 164, 'J', 62),
    (510, 267, 'K', 59), (602, 494, 'J', 65), (542, 211, 'K', 61), (814, 237, 'K', 108), (1144, 609, 'K', 121),
]
okC = {k: True for k in ('C1', 'C2', 'C3', 'C4', 'C5', 'C7', 'D')}
stats = []
mx5 = mx7 = mxD = 0.0
for (b, x, which, E) in CASES:
    m = b - 1
    Eact = (J_exact if which == 'J' else K_exact)(b, x, -(-b // 5))
    assert Eact >= E, ('end shorter than stated', b, x, Eact)
    D = end_setup(b, x, which, E)
    T, n2, X = D['T'], D['n2'], D['X']
    f = [p for p in range(2, m + 1) if m % p == 0 and is_prime(p)]
    M = f[-1]; G = m // M
    assert x % M != 0 and M >= T
    d = gcd(X, m); rho = sqrt(m / d) / T
    Vs, Us = fourier_data(D)
    # C1: the full minorant average is <= 0
    full = 0.0; mass = 0.0; res = 0.0; nonres_max = 0.0
    for h in range(2 * b):
        Fh = Fhat(h / b)
        term = (Fh * e1(-h / (2.0 * b)) * Vs[h] * Us[h]).real
        wgt = 1 if h == 0 else 2
        full += wgt * term; mass += wgt * Fh * abs(Vs[h])
        if h % M == 0:
            res += wgt * term
        elif h <= 2 * m - 1:
            nonres_max = max(nonres_max, abs(Us[h]))
    if full > 1e-9: okC['C1'] = False
    if nonres_max > rho * (1 + 1e-9): okC['C2'] = False
    if mass > b / n2 * (1 + 1e-9): okC['C3'] = False
    rhs = rho * (b / n2 - 0.5) + pi * pi / (12 * b ** 3)
    if res > rhs + 1e-9: okC['C4'] = False
    # C5: physical form of the resonant sum
    m3 = m ** 3; lam = b / M
    phys = 0.0; model_err = 0.0
    g = gcd(x * x, m)
    for p, vp in D['v'].items():
        y = D['ysq'][p]
        lp = D['lfun'](p); unwr = D['A'] + lp; rho0 = unwr % g
        for kap in range(-T + 1, T):
            k = D['k0'] + kap
            wk = (T - abs(kap)) / (T * T)
            W = b * D['Nk'][k] / m3 - y - 0.5
            inner = res_physical(b, M, W, Z=40.0)
            phys += vp * wk * inner
            if G == g:
                Om = ((X * (k * m + 1)) % (g * m * m)) / (m * m)       # Omega_k mod g
                model = phig(Om + unwr / b - rho0, g, Z=40.0)
                model_err = max(model_err, abs(model - inner))
    err5 = abs(phys - (M / b) * res); mx5 = max(mx5, err5)
    if err5 > 2e-6: okC['C5'] = False
    if G == g:
        mx7 = max(mx7, model_err * m)
        if model_err * m > 40: okC['C7'] = False
    # D: prime m, the resonant terms in closed form and (P1)
    if G == 1:
        cl1 = cl2 = 0.0
        m2 = m * m
        for p, vp in D['v'].items():
            y = D['ysq'][p]
            for kap in range(-T + 1, T):
                k = D['k0'] + kap
                wk = (T - abs(kap)) / (T * T)
                Om = ((X * (k * m + 1)) % m2) / m2
                cl1 += vp * wk * cos(2 * pi * (Om + (y + 0.5) / b)); cl2 += vp * wk * cos(4 * pi * (Om + (y + 0.5) / b))
        closed = 0.5 - 2 * Fhat(m / b) * cl1 + 2 * Fhat(2 * m / b) * cl2
        errD = abs(closed - res); mxD = max(mxD, errD)
        P1 = abs(sum(e1(D['a'][i] / b) for i in D['I']) / n2); Q1 = abs(sum(e1(D['bb'][j] / b) for j in D['J']) / n2)
        U1 = DT(T, (X % m) / m)
        if errD > 1e-9 or abs(abs(Us[m]) - U1) > 1e-9 or abs(abs(Vs[m]) - P1 * Q1) > 1e-9: okC['D'] = False
        if U1 * P1 * Q1 < kappa(m, T=T) - 1e-12: okC['D'] = False
    stats.append('b=%d x=%d %s E=%d T=%d G=%d M=%d: full=%.4f res=%.4f rhs=%.3f max|U|nonres/rho=%.3f mass/(b/n2)=%.3f'
                 % (b, x, which, E, T, G, M, full, res, rhs, nonres_max / rho, mass / (b / n2)))
for s_ in stats:
    print('    ' + s_)
report('C1', okC['C1'], 'minorant average <= 0 on %d real ends (digit forms [X5.1], windows, median split asserted)' % len(CASES))
report('C2', okC['C2'], '|U(h)| <= sqrt(m/d)/T for every h not in MZ, 1 <= h <= 2m-1')
report('C3', okC['C3'], 'mass  sum F|V| <= b/n2')
report('C4', okC['C4'], 'Theorem 1 (i): resonant sum <= rho(b/n2 - 1/2) + pi^2/(12 b^3)   [= C6]')
report('C5', okC['C5'], 'Theorem 1, physical form = (M/b) x Fourier form: max error %.2e' % mx5)
report('C7', okC['C7'], 'section 5: inner sum = Phi_g(Omega_k + lambda_p - rho_0) up to %.1f/m (cases with G = g)' % mx7)
report('D', okC['D'], 'prime m: resonant terms = 1/2 - 2F cos + 2F cos (max error %.1e); |U(m)| = D_T(X/m); |V(m)| = |P1||Q1|; (P1) holds' % mxD)


# C8: the numbers quoted in section 5
def integ(fun, lo, hi, n=400):
    h = (hi - lo) / n
    s_ = fun(lo) + fun(hi)
    for i in range(1, n):
        s_ += (4 if i % 2 else 2) * fun(lo + i * h)
    return s_ * h / 3


Ibump = integ(f_minorant, -0.5, 0.5)
lines = ['int_{-1/2}^{1/2} f = %.5f' % Ibump]
okC8 = abs(integ(lambda t: phig(t, 2), 0, 2) - 0.5) < 1e-6
w0s = {}
for g in (2, 3, 4):
    I01 = integ(lambda t: phig(t, g), 0, 1); I12 = integ(lambda t: phig(t, g), 1, 2)
    H = lambda w: integ(lambda t: phig(t, g), g - 1 + w, g + w, n=200)     # unit arc overlapping the bump by w
    lo_, hi_ = 0.0, 0.9
    assert H(lo_) < 0 < H(hi_)
    for _ in range(40):
        mid = (lo_ + hi_) / 2
        if H(mid) < 0: lo_ = mid
        else: hi_ = mid
    w0s[g] = lo_
    lines.append('g=%d: int_0^1 Phi = %.5f, int_1^2 Phi = %.5f, unit arc overlapping the bump by w has integral <= 0 for w <= %.3f'
                 % (g, I01, I12, lo_))
# the same with the drift of the cube phase: pi = uniform[0,1] * triangle of full width D (the Fejer weight on k),
# centred in the free arc (1, g); D0(g) = least D with a positive certificate value (sharp law: D = g - 2)
D0s = {}
for g in (2, 3, 4):
    Hg = [integ(lambda t: phig(t, g), c_, c_ + 1, n=60) for c_ in [i * g / 240.0 for i in range(240)]]   # H(c) on a grid of step g/240
    def Hat(c_):
        u = (c_ % g) / (g / 240.0); i = int(u); fr = u - i
        return Hg[i % 240] * (1 - fr) + Hg[(i + 1) % 240] * fr
    def val(Dw):
        c0 = 1 + (g - 2) / 2.0                       # arc [c0, c0 + 1] centred in (1, g)
        n_ = 200; tot = 0.0
        for i in range(n_):
            u = -Dw / 2 + (i + 0.5) * Dw / n_
            tot += Hat(c0 + u) * (1 - abs(u) / (Dw / 2)) / (Dw / 2) * (Dw / n_)
        return tot
    lo_, hi_ = g - 2 + 0.01, g - 2 + 1.9
    assert val(lo_) < 0 < val(hi_)
    for _ in range(30):
        mid = (lo_ + hi_) / 2
        if val(mid) < 0: lo_ = mid
        else: hi_ = mid
    D0s[g] = lo_
    lines.append('g=%d: with a triangular drift of full width D the certificate value is <= 0 up to D0 = %.3f (sharp law: %d)' % (g, lo_, g - 2))
for l_ in lines:
    print('    ' + l_)
report('C8', okC8 and abs(Ibump - 0.5303) < 1e-4 and all(0.13 < w0s[g] < 0.18 for g in w0s), 'section 5 numbers: bump integral 0.5303, lobes, tolerated overlap 0.14-0.17 (as quoted)')


# =============================================================== E. Lemma H
SQ2 = sqrt(2.0)
ok = True; tight = 0.0; ncase = 0
def lemmaH_check(th):
    global ok, tight, ncase
    T = len(th)
    S1 = abs(sum(e1(t) for t in th)); S2 = abs(sum(e1(2 * t) for t in th))
    bound = SQ2 / 4 * T + 0.5 * S1 + SQ2 / 8 * S2
    n2 = (T + 1) // 2
    for d_ in range(32):
        psi = d_ / 32.0
        order = sorted(range(T), key=lambda j: -cos(2 * pi * (th[j] - psi)))
        for size in (n2, max(1, T // 3), min(T, n2 + T // 5)):
            val = abs(sum(e1(th[j]) for j in order[:size]))
            if val > bound + 1e-9: ok = False
            tight = max(tight, val / bound)
    for _ in range(4):
        Jr = random.sample(range(T), random.randint(1, T))
        if abs(sum(e1(th[j]) for j in Jr)) > bound + 1e-9: ok = False
    ncase += 1
for _ in range(600):
    T = random.randint(2, 90)
    lemmaH_check([random.random() for _ in range(T)])
for _ in range(250):                                   # arithmetic progressions mod 1 (the real use)
    T = random.randint(4, 90); al = random.random() if random.random() < 0.5 else random.randint(1, 9) / random.randint(2, 12) + random.uniform(-0.02, 0.02)
    lemmaH_check([(0.3 + j * al) % 1.0 for j in range(T)])
for n_ in (1, 5, 20):                                  # four equal clusters: equality
    lemmaH_check([0.0] * n_ + [0.25] * n_ + [0.5] * n_ + [0.75] * n_)
report('E', ok and tight > 1 - 1e-9, 'Lemma H: %d samples x (32 directions x 3 sizes + random subsets); max ratio %.9f' % (ncase, tight))


# =============================================================== F. Lemma S
ok = True; worst = 0.0
for _ in range(3000):
    m = random.randint(50, 10 ** 6); b = m + 1; s = random.randint(1, m - 1); l = random.randint(0, m - 1)
    T = random.randint(2, 300); kc = random.randint(0, 1000); h = random.randint(1, 3)
    nz = abs((h * s / m) - round(h * s / m))
    if nz < 1e-12:
        continue
    tot = abs(sum(e1(h * ((l + (kc + i) * s) % m) / b) for i in range(T)))
    bound = 1 / (2 * nz) + 2 * pi * h * T / b
    worst = max(worst, tot / bound)
    if tot > bound * (1 + 1e-9): ok = False
report('F', ok, 'Lemma S: 3000 random (m, s, l, T, h): max ratio %.4f' % worst)


# =============================================================== G. Lemma D
ok = True
for T in list(range(2, 60)) + [100, 333, 1000, 34567]:
    prev = 1.0
    for i in range(1, 201):
        z = i / (200.0 * T)                      # z in (0, 1/T]
        v = DT(T, z)
        if v > prev + 1e-12: ok = False          # (b) nonincreasing
        prev = v
        for t in (T, 0.9 * T, 0.5 * T + 0.37, 1.0):
            if 0 < t <= T and v > DT(t, z) + 1e-12: ok = False     # (c)
    for i in range(0, 200):
        z = 1.0 / T + i * (0.5 - 1.0 / T) / 199
        if DT(T, z) > 0.25 + 1e-12: ok = False   # (a)
report('G', ok, 'Lemma D (a), (b), (c) on grids, T = 2..59, 100, 333, 1000, 34567')


# =============================================================== H. Lemma Z
ok = True; nhit = 0; hits = set()
for m in primes_in(3, 4000):
    for x in range(1, m):
        s = x * x % m; tau = cen(s * x, m)
        for h in (1, 2):
            sg = cen(h * s, m)
            if abs(sg) ** 3 + h ** 3 * tau * tau < m:
                nhit += 1
                t0 = round(abs(tau) ** (1.0 / 3)) * (1 if tau > 0 else -1)
                if t0 ** 3 != tau or (x - t0) % m != 0 or sg != h * t0 * t0: ok = False
                hits.add(t0)
report('H', ok, 'Lemma Z: every prime m < 4000, every x, h in {1,2}: %d cases with |sigma|^3 + h^3 tau^2 < m, all x = t0 (t0 in %s)' % (nhit, sorted(hits)))


# =============================================================== I. Lemma X
ok = True
bs = list(range(9, 200001)) + [random.randint(10 ** 6, 10 ** 12) for _ in range(2000)]
for b in bs:
    m = b - 1
    q, r = divmod(b ** 5, m * m)
    if not (q == b ** 3 + 2 * b * b + 3 * b + 4 and r == 5 * b - 4): ok = False
    q, r = divmod(b ** 4, m ** 3)
    if not (q == b + 3 and r == 6 * b * b - 8 * b + 3): ok = False
    q, r = divmod(b ** 5 * (m - 1) ** 2, m * m)
    if not (q == (b - 3) * b ** 4 + (b - 1) * b ** 3 + b + 2 and r == 3 * b - 2): ok = False
    q, r = divmod(b ** 5 * (m - 1) ** 3, m ** 3)
    if not (q == (b - 3) * b ** 4 + 2 * b * b + 3 * b + 3 and r == 2 * b * b - 6 * b + 3): ok = False
    if not (((b - 2) ** 2 * pow(m * m, -1, b * b)) % (b * b) == 4 + 4 * b): ok = False
okI2 = True; nI = 0
for b in range(41, 4001):
    m = b - 1; L = -(-b // 5)
    if L - 1 < 8:
        continue
    nI += 1
    if J_exact(b, 1, L) != 0 or K_exact(b, 1, L) != 7 or J_exact(b, m - 1, L) > 1 or K_exact(b, m - 1, L) != 7:
        okI2 = False
report('I', ok and okI2, 'Lemma X: identities for b = 9..200000 and 2000 random b <= 10^12; exact J, K of x = 1, m-1 for %d bases in [41, 4000]' % nI)


# =============================================================== J. constants
BP = B_P()
ok1 = (BP == 14287922) and P_ok(BP) and not P_ok(BP - 1)
grid = sorted(set([BP + i for i in range(0, 2000)] + [int(BP * 1.0005 ** i) for i in range(1, 14000) if BP * 1.0005 ** i < 2e10]
                  + [random.randint(BP, 10 ** 10) for _ in range(3000)]))
prevk = -1e9; okmono = True; prevD = 9.0; prevnu = 9.0
for m in grid:
    k = kappa(m); D8 = DT(tlow(m), 8.0 / m); nv = nu(Lam_max(m), m + 1)
    if not P_ok(m): ok1 = False
    if k < prevk - 1e-13 or D8 > prevD + 1e-13 or nv > prevnu + 1e-13: okmono = False
    prevk, prevD, prevnu = k, D8, nv
print('    B_P = %d: kappa = %.6f, D_t(8/m) = %.6f, Lambda* = %.4f, nu = %.6f' % (BP, kappa(BP), DT(tlow(BP), 8.0 / BP), Lam_max(BP), nu(Lam_max(BP), BP + 1)))
# J1: kappa(m, T) increasing in T
okT = True
for m in (10 ** 6, 6880923, BP, 10 ** 8):
    t = tlow(m); prev = -1e9
    for i in range(200):
        T = t * (1 + i / 100.0)
        if T < 8 * (m + 1):
            k = kappa(m, T=T)
            if k < prev - 1e-13: okT = False
            prev = k
report('J1', okT and okmono, 'kappa(m, T) increasing in T; kappa(m) increasing, D_t(8/m) and nu(Lambda*(m)) decreasing on the grid')
report('J2', ok1, 'B_P = 14,287,922: (C1)-(C3) hold at B_P, fail at B_P - 1, hold at %d grid points up to 2*10^10' % len(grid))
m0 = 6880923
ok3 = kappa(m0) > 0.25 and DT(tlow(m0), 11.0 / m0) < kappa(m0) - 1e-9 and not P_ok(m0)
prevD = 9.0
tm = []
for m in [m0 + i for i in range(0, 3000)] + [int(m0 * 1.001 ** i) for i in range(1, 8000) if m0 * 1.001 ** i < 2e10]:
    D11 = DT(tlow(m), 11.0 / m)
    if not (kappa(m) > 0.25 and D11 < kappa(m) - 1e-9) or D11 > prevD + 1e-13: ok3 = False
    prevD = D11
    if m < BP + 10:
        tm.append(tau_max(m))
ok3 = ok3 and max(tm) <= 10
print('    m = 6,880,923: kappa = %.5f, D_t(11/m) = %.5f, tau_max = %d' % (kappa(m0), DT(tlow(m0), 11.0 / m0), tau_max(m0)))
report('J3', ok3, 'Lemma G1: kappa > 1/4 and D_t(11/m) < kappa from 6,880,923 on (grid); tau_max <= 10 on [6,880,923, B_P]')


# =============================================================== K. the finite part (gap.py output)
gapfile = os.path.join(HERE, 'gap_6880923_14287922.out')
okK = os.path.exists(gapfile)
npr = nd = nund = 0; mxst = 0; nxt = 6880923; nU = 0
if okK:
    for line in open(gapfile):
        w = line.split()
        if w[0] == 'U':
            nU += 1
        elif w[0] == 'B':
            lo_, hi_ = int(w[1]), int(w[2])
            if lo_ != nxt: okK = False
            nxt = hi_ + 1
            npr += int(w[3]); nd += int(w[4]); mxst = max(mxst, int(w[5])); nund += int(w[6])
    if nxt != BP: okK = False
    if nund != 0 or nU != 0: okK = False
cnt = 0
lo_ = 6880923
allp_sample = []
while lo_ < BP:
    hi_ = min(BP, lo_ + 1000000)
    ps = primes_in(lo_, hi_); cnt += len(ps)
    allp_sample += random.sample(ps, 150)
    lo_ = hi_
okK = okK and cnt == npr
print('    gap file: blocks contiguous to %d (need %d); primes %d (independent sieve: %d); digits %d; undecided %d; max cube positions examined %d'
      % (nxt - 1, BP - 1, npr, cnt, nd, nund + nU, mxst))
report('K1', okK, 'G2: every prime in [6,880,923, B_P) done, no digit undecided')
# K2: independent re-check of a sample with lib5's own sieves and Euler's criterion for the number of roots
okK2 = True; nchk = 0
for m in allp_sample:
    b = m + 1; E0 = -(-m // 10); cr = CubeRoots(m)
    for tau in range(-12, 13):
        if tau == 0:
            continue
        rs = cr.roots(tau)
        want = 1 if m % 3 == 2 else (3 if pow(tau % m, (m - 1) // 3, m) == 1 else 0)
        if len(rs) != want or len(set(rs)) != want or any(pow(x, 3, m) != tau % m for x in rs): okK2 = False
        for x in rs:
            if x in (1, m - 1):
                continue
            nchk += 1
            if sieve_low(b, x, E0) or sieve_high(b, x, E0): okK2 = False
report('K2', okK2, 'G2 re-done with lib5.sieve_low / sieve_high on %d random primes of the range (%d digits); root counts by Euler' % (len(allp_sample), nchk))
# K3: the root finder on EVERY prime of the range: every root cubes to tau, the number of roots is the one given by
# Euler's criterion (so the list is complete), and the total number of digits equals the gap file's
okK3 = True; ndig = 0
TAUS = [t_ for t_ in range(-12, 13) if t_ != 0]
lo_ = 6880923
while lo_ < BP:
    hi_ = min(BP, lo_ + 500000)
    for m in primes_in(lo_, hi_):
        cr = CubeRoots(m); m3_ = m % 3; e3 = (m - 1) // 3
        for tau in TAUS:
            rs = cr.roots(tau); a_ = tau % m
            want = 1 if m3_ == 2 else (3 if pow(a_, e3, m) == 1 else 0)
            if len(rs) != want:
                okK3 = False
            for x in rs:
                if x * x % m * x % m != a_:
                    okK3 = False
                if x != 1 and x != m - 1:
                    ndig += 1
    lo_ = hi_
report('K3', okK3 and ndig == nd, 'cube roots of tau, 1 <= |tau| <= 12, for every prime of the range: all verified, counts = Euler; digits other than 1, m-1: %d (gap file: %d)' % (ndig, nd))


# =============================================================== L. conclusions against enumeration
# L1: the exhaustive enumeration of XII5 (every digit with an end >= 3m/40, b <= 30001): none at prime m for b >= 3000
enumf = os.path.join(HERE, '..', 'XII5', 'enum_101_30001.out')
cntp = 0; mxratio = 0.0; nbase_p = 0; seenB = set()
for line in open(enumf):
    w = line.split()
    if w[0] == 'B':
        b = int(w[1])
        if b >= 3000 and is_prime(b - 1): nbase_p += 1
    elif w[0] == 'E':
        b = int(w[1]); m = b - 1
        if b >= 3000 and is_prime(m):
            cntp += 1; mxratio = max(mxratio, int(w[4]) / m)
report('L1', cntp == 0, 'enumeration (all digits): %d prime m with 3000 <= b <= 30001, digits with an end >= 3m/40: %d' % (nbase_p, cntp))
# L2: random digits of primes above B_P and in the gap: both ends < m/10
okL = True; nL = 0; mxs = 0
Lpr = [p for p in primes_in(BP, BP + 400)][:2] + [p for p in primes_in(10 ** 8, 10 ** 8 + 400)][:1] + [p for p in primes_in(9 * 10 ** 6, 9 * 10 ** 6 + 400)][:1]
for m in Lpr:
    b = m + 1; E0 = -(-m // 10)
    for _ in range(40000):
        x = random.randint(2, m - 2)
        l_, h_, st = probe_fast(b, x, E0)
        nL += 1; mxs = max(mxs, st)
        if l_ or h_: okL = False
report('L2', okL, 'random digits: %d digits of the primes %s: a collision inside both ends of length ceil(m/10) (max positions %d)' % (nL, Lpr, mxs))
# L3: the classified digits (|tau| <= 12) for primes above B_P
okL3 = True; nL3 = 0
L3pr = primes_in(BP, BP + 3000)[:150] + [p for p in primes_in(5 * 10 ** 7, 5 * 10 ** 7 + 2000)][:60] + [p for p in primes_in(10 ** 9, 10 ** 9 + 1000)][:20]
for m in L3pr:
    b = m + 1; E0 = -(-m // 10); cr = CubeRoots(m)
    for tau in range(-12, 13):
        if tau == 0: continue
        for x in cr.roots(tau):
            if x in (1, m - 1): continue
            l_, h_, st = probe_fast(b, x, E0); nL3 += 1
            if l_ or h_: okL3 = False
report('L3', okL3, 'Theorem P above B_P on the slow classes: %d digits with x^3 = tau, |tau| <= 12, of %d primes in [B_P, 10^9]' % (nL3, len(L3pr)))


# =============================================================== M. the law of SKETCH.md (data, not a theorem)
rows = []
for line in open(enumf):
    w = line.split()
    if w[0] != 'E': continue
    b = int(w[1]); x = int(w[2]); e = int(w[4]); m = b - 1
    if b < 3000: continue
    g = gcd(x * x, m); X = x ** 3
    best = None
    for q in range(1, g + 1):
        t = cen(q * X, g * m)
        if best is None or abs(t) < best[1]: best = (q, abs(t), t)
    rows.append((b, x, e, g, best[0], best[2], m % g == 0 and is_prime(m // g)))
ng2 = sum(1 for r in rows if r[3] <= 2)
exc = max((r[2] / (r[0] - 1) - min(1.0 / r[3], (r[3] - 2 * r[4]) / abs(r[5])), r) for r in rows if r[6] and r[0] >= 10000 and 2 * r[4] < r[3])
nviol = sum(1 for r in rows if r[6] and r[0] >= 10000 and 2 * r[4] >= r[3])
print('    digits with an end >= 3m/40, b >= 3000: %d; with g <= 2: %d; m/g prime, b >= 10000 and q >= g/2: %d' % (len(rows), ng2, nviol))
print('    largest excess of end/m over min(1/g, (g-2q)/|tau|), m/g prime, b >= 10000: %.4f at (b, x, end, g, q, tau) = %s' % (exc[0], exc[1][:6]))
report('M', ng2 == 0 and nviol == 0 and exc[0] <= 0.03, 'SKETCH law (data): no g <= 2, no q >= g/2, excess <= 0.03 (kill criterion not met)')

# =============================================================== R. Lemma R (exact counting on a rectangle)
ok = True; worst = 0.0; nR = 0; npos = 0
smallp = primes_in(29, 1500)
for _ in range(400):
    M = random.choice(smallp)
    T1 = random.randint(1, min(M, 60)); T2 = random.randint(1, min(M, 60)); T3 = random.randint(1, min(M, 200))
    al = random.randint(1, M - 1); be = random.randint(0, M - 1); ga = random.randint(0, M - 1)
    s = random.randint(1, M - 1); c = random.randint(0, M - 1)
    t0 = random.randint(-500, 500); p0 = random.randint(-500, 500); y0 = random.randint(0, M - 1)
    Qf = lambda t: (al * (t * (t - 1) // 2) + be * t + ga) % M           # integer-valued quadratic, M does not divide al
    def w3(y):                                   # the triangle (T3 - |y' - y0|)_+ summed over y' = y (mod M); T3 <= M
        dd = (y - y0) % M
        if dd == 0:
            return T3
        return max(T3 - dd, 0) + max(T3 - (M - dd), 0)
    pos = defaultdict(int); mainsum = 0
    for p in range(p0 - T2 + 1, p0 + T2):
        w2 = T2 - abs(p - p0); r_ = (c + p * s) % M
        pos[r_] += w2; mainsum += w2 * w3(r_)
    N = 0
    for t in range(t0 - T1 + 1, t0 + T1):
        r_ = Qf(t)
        if r_ in pos:
            N += (T1 - abs(t - t0)) * w3(r_) * pos[r_]
    main = T1 * T1 * mainsum / M; err = sqrt(M) * T1 * T2 * T3
    nR += 1
    if abs(N - main) > err * (1 + 1e-9): ok = False
    worst = max(worst, abs(N - main) / err)
    if main > err: npos += 1
report('R', ok, 'Lemma R: %d random (M, Q, s, c, T1, T2, T3): |N - main| <= sqrt(M) T1 T2 T3, max ratio %.3f; main > error in %d cases' % (nR, worst, npos))

print('TOTAL %s  (%d parts failed: %s)  elapsed %.1fs' % ('PASS' if not FAIL else 'FAIL', len(FAIL), FAIL, time.time() - T0))
sys.exit(0 if not FAIL else 1)
