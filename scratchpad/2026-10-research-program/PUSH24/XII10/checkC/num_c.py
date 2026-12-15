# Referee C, XII-10: independent recomputation of the analytic constants.
# Written from the text of PROOF.md only (no author code reused).
import math, sys
pi = math.pi
ALPHA = 0.0885

def Fh(t):  # F = f-hat, (2 - |t| + sin(pi|t|)/pi)/4 on |t|<=2
    t = abs(t)
    if t >= 2: return 0.0
    return (2 - t + math.sin(pi * t) / pi) / 4

def sinc(u):
    if u == 0: return 1.0
    return math.sin(pi * u) / (pi * u)

def kappa(z):
    if z == 0: return 1.0
    return (pi * z / math.sin(pi * z)) ** 2

def wbar(j, b0):
    return 2 * Fh(j / 9) + 17 / (9 * b0)

def Ebar(m, d):
    b = m + 1
    t = (ALPHA * m - 6) / 2
    return math.sqrt(m / d) / t * (2 * b / t - 0.5) + 3 * pi**2 / (4 * b**3)

# ---------------- Computation T at M0 ----------------
def compT(M0, B=20):
    m0 = 9 * M0; b0 = m0 + 1
    t0 = (9 * ALPHA * M0 - 6) / 2
    th9 = 0.5 - Ebar(m0, 9); th1 = 0.5 - Ebar(m0, 1)
    out9 = []
    tmax = int(B / (1.5 * ALPHA - 1 / M0))
    for q in range(1, 18):
        for t in range(1, tmax + 1):
            s = 0.0
            for j in range(1, 18):
                if j % q == 0:
                    i = j // q
                    v = (sinc(1.5 * ALPHA * i * t) ** 2 + pi * i * t / M0) * kappa(i * t / (3 * M0))
                    s += wbar(j, b0) * min(1.0, v)
                else:
                    s += wbar(j, b0) / (4 * B * B)
            if s >= th9: out9.append((q, t, s))
    P = [1, 2, 4, 5, 7, 8, 10, 11, 13, 14, 16, 17]
    taumax = int(9 * B / (0.5 * ALPHA - 3 / (9 * M0)))
    out1 = []
    for q in P:
        for tau in range(1, taumax + 1):
            if math.gcd(q, tau) != 1: continue
            if tau % 9 not in (q % 9, (-q) % 9): continue
            s = 0.0
            for j in range(1, 18):
                g = math.gcd(j, 9); p = j // g; r = 9 // g
                extra = (r - 1) * r * r / t0**2
                if p % q == 0:
                    i = p // q
                    v = (sinc(0.5 * ALPHA * i * tau / r) ** 2 + 3 * pi * i * tau / (9 * M0 * r)) * kappa(i * tau / (9 * M0 * r))
                    s += wbar(j, b0) * r ** -0.5 * (min(1.0, v) + extra)
                else:
                    s += wbar(j, b0) * r ** -0.5 * (1 / (4 * B * B) + extra)
            if s >= th1: out1.append((q, tau, s))
    # empty-case bounds
    s9e = sum(wbar(j, b0) / (4 * B * B) for j in range(1, 18))
    s1e = 0.0
    for j in range(1, 18):
        g = math.gcd(j, 9); r = 9 // g
        s1e += wbar(j, b0) * r ** -0.5 * (1 / (4 * B * B) + (r - 1) * r * r / t0**2)
    return th9, th1, out9, out1, s9e, s1e

# ---------------- Theorem A ----------------
def epsbar(ell, MA, R, Nprof, special=False):
    # Nprof(r) -> lower bound on T2*sin(pi N_r/M) (uniform), per the text
    fac = (1 - (pi * (R + 1) / MA) ** 2 / 6) ** -2
    s = 0.0
    for r in range(1, R + 1):
        a = (sinc(r * ell / 2) ** 2 + 4 * pi * r / MA) * fac
        ts = Nprof(r)
        s += 2 * a * min(1.0, 1 / ts**2)
    last = (0.60175 + 2 / MA) / ((0.39825 - 2 / MA) * (ell / 2 - 4 / MA) ** 2 * pi**2 * (R + 1) ** 2) * fac
    return s + last

def thmA(q0, t, R, N, MA, special=False):
    g_inf = (9 - 2.3895 * t) / q0
    D_inf = 2.3895 * t / q0
    eg = 3 * t * (6 + 2 * q0) / (q0 * MA)
    ell = (1 - (g_inf + eg) / 2) / 2
    ok_D = ell <= D_inf - eg
    if not special:
        def prof(r):
            return (0.39825 - 2 / MA) * pi * N * (1 - (pi * N / MA) ** 2 / 6)
    else:
        def prof(r):
            if r % 4 == 0:
                k = r // 4
                return (0.39825 - 2 / MA) * pi * k * (1 - (pi * k / MA) ** 2 / 6)
            return (0.39825 - 2 / MA) * MA * math.sin(pi / 8)
    eps = epsbar(ell, MA, R, prof)
    def star(M):
        L = (ell / (6 * t) - 1 / M) * (0.39825 - 2 / M) * (ell / 2 - 4 / M) * (1 - eps)
        Rr = (1 + 8 / math.sqrt(M)) / math.sqrt(M)
        return L / Rr
    MI = q0 * q0 * (N - 1) ** 3 + R**3 * t * t + 1 if not special else None
    return dict(g=g_inf, ell=ell, okD=ok_D, eps=eps, ratio=star(MA), ratio_m1=star(MA - 1), MI=MI)

# ---------------- Theorem B ----------------
def h(w):
    if abs(abs(w) - 1) < 1e-12: return 0.5
    return abs(sinc(w) / (1 - w * w))

def h2(w):
    for c, v in ((1, None), (2, None)):
        pass
    if abs(abs(w) - 1) < 1e-9 or abs(abs(w) - 2) < 1e-9:
        w = w + 1e-7
    return abs(sinc(w) / ((1 - w * w) * (1 - w * w / 4)))

def env(u):
    return 8.005 / (pi * u * (u * u - 4.000001))

def tau_j(j, R0, rmax=2_000_000):
    s = 0.0
    for r in range(R0 + 1, rmax):
        s += env(r - j / 9) + env(r + j / 9 - 1e-6)
    # integral tail beyond rmax: env(u) ~ 8.005/(pi u^3), two terms
    s += 2 * 8.005 / (pi * 2 * (rmax - 2) ** 2)
    return s + 1e-8

def tau2(R0, rmax=200000):
    s = 0.0
    for r in range(R0 + 1, rmax):
        s += 128.01 / (pi * (r - 4.000001) ** 5)
    s += 128.01 / (pi * 4 * (rmax - 5) ** 4)
    return 2 * s + 1e-8

def certU(q0, tau, M0, Nv):
    m0 = 9 * M0; b0 = m0 + 1
    mu0 = 1 / (ALPHA - 6 / m0)
    t0 = (ALPHA * m0 - 6) / 2
    def mn(r): return min(1.0, mu0 / Nv[r - 1])
    errs = {}
    for j in range(0, 18):
        e = 0.0
        if j != 0:
            e += (h(j / 18) + 2e-5) / (t0 * math.sin(pi / 9))
        for r in list(range(-12, 0)) + list(range(1, 13)):
            e += (h((r - j / 9) / 2) + 2e-5) * mn(abs(r))
        e += tau_j(j, 12, rmax=20000)
        errs[j] = e
    e2 = sum((h2(r / 2) + 2e-5) * mn(abs(r)) for r in list(range(-12, 0)) + list(range(1, 13))) + tau2(12)
    Xi = (1 + e2) / ((1 - errs[0]) ** 2 * math.sqrt(1 - 1 / m0**2))
    res = 0.0
    for j in range(1, 18):
        g = math.gcd(j, 9); p = j // g; r = 9 // g
        wb = wbar(j, b0)
        if p % q0 == 0:
            i = p // q0
            v = min(1.0, (sinc(0.04425 * i * tau / r) ** 2 + 3 * pi * i * tau / (m0 * r)) * kappa(i * tau / (m0 * r)))
            U = r ** -0.5 * (v + (r - 1) * r * r / t0**2)
        else:
            rho = 1 / q0 - p * tau / (q0 * m0)
            U = r ** -0.5 * ((r / (2 * t0 * rho)) ** 2 + (r - 1) * r * r / t0**2)
        if j % 9 != 0:
            PQ = (errs[j] / (1 - errs[0])) ** 2
        else:
            PQ = 1.0
        if p % q0 != 0 and j % 9 != 0:
            PQ = min(PQ, 1.0)
        res += wb * min(PQ, 1.0) * U
    t = t0
    nonres = math.sqrt(m0) / t * (3 * b0 * Xi / t - 0.5) + 3 * pi**2 / (4 * b0**3)
    return errs[0], e2, Xi, res, nonres, res + nonres, errs

# ---------------- Theorem D ----------------
def thmD(M):
    m = 9 * M; b = m + 1
    cG = 9 / (4 / 45 - 8.8 / m)
    E = 24 * math.sqrt(m) * (m + 1) / ((4 * m / 45 - 7.8) * m)
    gen = (8.5 + 36 / b) * (cG / 486) ** 2 + E + 3 * pi**2 / (4 * b**3)
    # family
    res = 0.0
    for i in range(1, 9):
        lo, hi = 0.6666 * i, 0.75 * i
        n = 20000
        sup = max(sinc(lo + (hi - lo) * k / n) ** 2 for k in range(n + 1))
        sup += pi * (hi - lo) / n  # Lipschitz slack on the grid
        res += wbar(2 * i, b) * min(1.0, sup * kappa(40 / (3 * M)))
    for j in range(1, 18, 2):
        res += wbar(j, b) * 1.01 / (0.39 * M) ** 2
    fam = res + E + 3 * pi**2 / (4 * b**3)
    return cG, E, gen, res, fam

if __name__ == '__main__':
    what = sys.argv[1]
    if what == 'T':
        th9, th1, o9, o1, s9e, s1e = compT(1777778)
        print('thresholds', round(th9, 6), round(th1, 6), 'empty', round(s9e, 6), round(s1e, 6))
        print('3|x listed', [(q, t, round(s, 4)) for q, t, s in o9])
        from collections import defaultdict
        d = defaultdict(list)
        for q, t, s in o1: d[q].append(t)
        for q in sorted(d): print('3!|x q0', q, d[q])
        print('count 3!|x', len(o1))
    elif what == 'A':
        for (q0, t, R, N, MA) in [(2, 3, 40, 60, 1552263), (4, 1, 200, 80, 16161395), (4, 3, 30, 20, 388061),
                                  (6, 3, 20, 15, 271314), (8, 1, 30, 12, 136820)]:
            r = thmA(q0, t, R, N, MA)
            print((q0, t), MA, {k: (round(v, 9) if isinstance(v, float) else v) for k, v in r.items()})
        r = thmA(8, 1, 40, None, 311261, special=True)
        print('(8,1) special', 311261, {k: (round(v, 9) if isinstance(v, float) else v) for k, v in r.items()})
    elif what == 'B':
        Nv = [1043, 810, 735, 544, 311, 147, 129, 88, 79, 61, 55, 46]
        for q0, taus in ((2, [7, 11, 25, 29, 43, 47, 61, 65]), (4, [5, 13, 23, 31, 41, 49, 59, 67])):
            for tau in taus:
                e0, e2, Xi, res, nr, tot, errs = certU(q0, tau, 1777778, Nv)
                print((q0, tau), 'err0 %.5f err2 %.5f Xi %.4f res %.5f nonres %.5f total %.5f' % (e0, e2, Xi, res, nr, tot))
    elif what == 'D':
        for M in (4775437, 5_000_011, 10**8):
            print(M, ['%.5f' % v for v in thmD(M)])
