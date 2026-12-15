# Reading B (XII7): exact small-case tests written independently of the authors' code.
# Parts: T1 Theorem 1 + Corollary P1 on real ends; Z Lemma Z exhaustive; H Lemma H adversarial; X Lemma X identities;
# D Lemma D grid.
import math, random, sys, cmath
from fractions import Fraction as Fr

random.seed(20261215)

def is_prime(n):
    if n < 2: return False
    i = 2
    while i * i <= n:
        if n % i == 0: return False
        i += 1
    return True

# ---------- digits straight from the definitions ----------
def high_digits(R, Q, b, n):
    """first n base-b digits after the point of R/Q (0<=R<Q) by long division; also the phases r/Q before each digit"""
    out = []; ph = []; r = R
    for _ in range(n):
        ph.append(Fr(r, Q)); r *= b; out.append(r // Q); r %= Q
    return out, ph

def low_digits(R, Q, b, n):
    """lowest n digits of the b-adic expansion of R/Q (gcd(Q,b)=1), R any integer"""
    qi = pow(Q, -1, b); out = []
    for _ in range(n):
        d = (R * qi) % b; out.append(d); R = (R - d * Q) // b
    return out

def lead_zeros(ds):
    z = 0
    while z < len(ds) and ds[z] == 0: z += 1
    return z

def J_K(x, m):
    b = m + 1; L = -(-b // 5)
    sq = low_digits(x * x, m * m, b, L); cu = low_digits(-x ** 3, m ** 3, b, L)
    seen = set(); J = 0
    for v in range(1, L):
        a, c = sq[v - 1], cu[v - 1]
        if a in seen: break
        seen.add(a)
        if c in seen: break
        seen.add(c); J = v
    hs, _ = high_digits(x * x, m * m, b, L + 2); hc, _ = high_digits(x ** 3, m ** 3, b, L + 2)
    z2 = lead_zeros(hs); z3 = lead_zeros(hc)
    K = 7
    for u in range(8, L):
        vals = hs[z2:u - 3] + hc[z3:u - 4]   # digits z2+1..u-3 (1-indexed) and z3+1..u-4
        if len(set(vals)) != len(vals): break
        K = u
    return J, K, z2, z3

def f(z):
    if abs(abs(z) - 0.5) < 1e-12: return 0.0
    if z == 0: return 1.0
    s = math.sin(2 * math.pi * z) / (2 * math.pi * z)
    return s * s / (1 - 4 * z * z)

def Fhat(t):
    t = abs(t)
    return (2 - t + math.sin(math.pi * t) / math.pi) / 4 if t <= 2 else 0.0

def DT(T, z):
    sz = math.sin(math.pi * z)
    if abs(sz) < 1e-300: return 1.0
    return (math.sin(math.pi * T * z) / (T * sz)) ** 2

def median_split(a, bb, T):
    n2 = (T + 1) // 2
    ia = sorted(range(T), key=lambda i: a[i]); jb = sorted(range(T), key=lambda j: bb[j])
    I = ia[T - n2:]; Jj = jb[:n2]
    if a[ia[T - n2]] >= bb[jb[n2 - 1]]:
        return I, Jj, 0
    I = ia[:n2]; Jj = jb[T - n2:]
    assert all(a[i] < bb[j] for i in I for j in Jj)
    return I, Jj, 1

def test_end(x, m, M, E, which, stats):
    b = m + 1; X = x ** 3; T = (E - 5) // 2; n2 = (T + 1) // 2
    s = (x * x) % m; q2 = (x * x) // m; d = math.gcd(X, m)
    if which == 'low':
        sq = low_digits(x * x, m * m, b, 2 * T + 2)
        binv = pow(b, -1, m ** 3)
        cph = [Fr((X * pow(binv, j + 1, m ** 3)) % m ** 3, m ** 3) for j in range(2 * T - 1)]
        cdig = low_digits(-X, m ** 3, b, 2 * T - 1)
        assert all(math.floor(b * cph[j]) == cdig[j] for j in range(2 * T - 1))
        A = s + 1; lof = lambda k: (k * s - q2 - 1) % m
        Ppos = list(range(2, 2 * T + 1)); kc = T + 1
        ydig = {k: sq[k] for k in Ppos}
    else:
        J_, K_, z2, z3 = J_K(x, m)
        hs, _ = high_digits(x * x, m * m, b, z2 + 2 * T + 2)
        hc, ph = high_digits(X, m ** 3, b, z3 + 2 * T + 2)
        cph = ph[z3:z3 + 2 * T - 1]   # phase before digit j (1-indexed j = z3+1 ...)
        A = -s; lof = lambda j: (q2 + j * s) % m
        Ppos = list(range(z2 + 1, z2 + 2 * T)); kc = z2 + T
        ydig = {j: hs[j - 1] for j in Ppos}
    # X5.1 form and window distinctness (X5.2)
    for p in Ppos:
        assert (ydig[p] - A - lof(p)) % b == 0, ("form", x, m, which, p)
    cd = [math.floor(b * c) for c in cph]
    alld = list(ydig.values()) + cd
    assert len(set(alld)) == len(alld), ("window not distinct", x, m, which)
    a = [lof(kc + i) for i in range(T)]; bb = [(j * s) % m for j in range(T)]
    I, Jj, eps = median_split(a, bb, T)
    for i in I:
        for j in Jj:
            assert (ydig[kc + i - j] - (A + eps * m + a[i] - bb[j])) % b == 0
    v = {}
    for i in I:
        for j in Jj:
            v[kc + i - j] = v.get(kc + i - j, 0) + 1 / (n2 * n2)
    w = [(T - abs(k)) / T ** 2 for k in range(-T + 1, T)]
    phif = [float(c) for c in cph]
    step = b / M
    # Theorem 1 LHS, f-form, n truncated at |z| <~ NZ
    NZ = 60.0
    lhs = 0.0
    for p, vp in v.items():
        y = ydig[p]
        for kk in range(2 * T - 1):
            z0 = b * phif[kk] - y - 0.5
            n0 = round(z0 / step); R = int(NZ / step) + 2
            acc = 0.0
            for n in range(n0 - R, n0 + R + 1):
                acc += f(z0 - n * step)
            lhs += vp * w[kk] * acc
    rho = math.sqrt(m / d) / T
    rhs = (M / b) * (rho * (b / n2 - 0.5) + math.pi ** 2 / (12 * b ** 3))
    # same LHS through the resonant Fourier sum (h in M Z, |h| < 2b), as a consistency check of identity (2)
    four = 0.0 + 0j
    for h in range(-2 * b + 1, 2 * b):
        if h % M: continue
        Fh = Fhat(h / b)
        if Fh == 0: continue
        V = sum(vp * cmath.exp(-2j * math.pi * h * ydig[p] / b) for p, vp in v.items())
        U = sum(w[kk] * cmath.exp(2j * math.pi * h * phif[kk]) for kk in range(2 * T - 1))
        four += Fh * cmath.exp(-1j * math.pi * h / b) * V * U
    four = (M / b) * four.real
    stats['n'] += 1
    stats['maxratio'] = max(stats['maxratio'], lhs / rhs)
    stats['maxid'] = max(stats['maxid'], abs(four - lhs))
    if lhs > rhs + 1e-6:
        print("THEOREM 1 FAILS", x, m, M, E, which, lhs, rhs); stats['fail'] += 1
    if M == m:  # Corollary P1 pieces
        P1 = abs(sum(cmath.exp(2j * math.pi * a[i] / b) for i in I)) / n2
        Q1 = abs(sum(cmath.exp(2j * math.pi * bb[j] / b) for j in Jj)) / n2
        Vm = abs(sum(vp * cmath.exp(-2j * math.pi * m * ydig[p] / b) for p, vp in v.items()))
        Um = abs(sum(w[kk] * cmath.exp(2j * math.pi * m * phif[kk]) for kk in range(2 * T - 1)))
        assert abs(Vm - P1 * Q1) < 1e-9 and abs(Um - DT(T, (X % m) / m)) < 1e-9, ("P1 pieces", x, m)
        kap = (1 - (math.sqrt(m) / T) * (4 * b / T - 1) - 3 * math.pi ** 2 / (2 * b ** 3)) / (1 + 2 / b)
        if Um * P1 * Q1 < kap - 1e-12:
            print("COR P1 FAILS", x, m, E, which); stats['fail'] += 1
        # intermediate inequality
        left = 0.5 - 2 * Fhat(m / b) * Vm * Um - 2 * math.pi ** 2 / (3 * b ** 3)
        if left > rho * (b / n2 - 0.5) + math.pi ** 2 / (12 * b ** 3) + 1e-12:
            print("P1 intermediate fails", x, m); stats['fail'] += 1
        stats['P1max'] = max(stats['P1max'], Um * P1 * Q1)

def part_T1():
    stats = dict(n=0, maxratio=-1e9, maxid=0.0, fail=0, P1max=0.0)
    cases = []
    # prime m: G = 1
    for m in [p for p in range(60, 700) if is_prime(p)][::5]:
        cases.append((m, m))
    # composite m = G*M
    for m in range(60, 500, 19):
        for M in set(pp for pp in range(2, m + 1) if m % pp == 0 and is_prime(pp)):
            if M >= 5 and M != m: cases.append((m, M))
    for (m, M) in cases:
        xs = list(range(1, m)); random.shuffle(xs)
        for x in xs[:150]:
            if x % M == 0: continue
            J, K, _, _ = J_K(x, m)
            for which, end in (('low', J), ('high', K)):
                if which == 'high' and end <= 7: continue
                if end < 7: continue
                for E in sorted({7, end, min(end, 2 * M + 6)}):
                    if E < 7 or E > end: continue
                    T = (E - 5) // 2
                    if T < 1 or T > M or T > 9: continue
                    test_end(x, m, M, E, which, stats)
    print("T1:", stats)

def part_Z():
    bad = 0; cnt = 0
    for m in [p for p in range(3, 2500) if is_prime(p)]:
        for x in range(1, m):
            s = x * x % m; X = x ** 3 % m
            tau = X if X <= m // 2 else X - m
            for h in (1, 2):
                sg = h * s % m; sg = sg if sg <= m // 2 else sg - m
                if abs(sg) ** 3 + h ** 3 * tau ** 2 < m:
                    cnt += 1
                    t0 = round(abs(tau) ** (1 / 3)) * (1 if tau > 0 else -1)
                    if not (t0 ** 3 == tau and (x - t0) % m == 0): bad += 1; print("Z fails", m, x, h)
    print("Z: instances", cnt, "failures", bad)

def part_H():
    worst = 0.0; n = 0
    for trial in range(4000):
        T = random.randint(2, 40)
        mode = trial % 4
        if mode == 0: th = [random.random() for _ in range(T)]
        elif mode == 1: th = [random.choice([0, .25, .5, .75]) + random.gauss(0, .01) for _ in range(T)]
        elif mode == 2: c = random.random(); th = [c + random.gauss(0, .15) for _ in range(T)]
        else:
            q = random.randint(2, 7); th = [random.randint(0, q - 1) / q for _ in range(T)]
        S1 = abs(sum(cmath.exp(2j * math.pi * t) for t in th)); S2 = abs(sum(cmath.exp(4j * math.pi * t) for t in th))
        bound = math.sqrt(2) / 4 * T + S1 / 2 + math.sqrt(2) / 8 * S2
        # best subset for many directions: take j with cos(2pi(th-psi))>0
        best = 0.0
        for k in range(64):
            psi = k / 64
            Jset = [t for t in th if math.cos(2 * math.pi * (t - psi)) > 0]
            best = max(best, abs(sum(cmath.exp(2j * math.pi * t) for t in Jset)))
        n += 1; worst = max(worst, best / bound)
    print("H: trials", n, "max (best subset)/bound", worst)

def polymul(p, q):
    r = [0] * (len(p) + len(q) - 1)
    for i, a in enumerate(p):
        for j, c in enumerate(q): r[i + j] += a * c
    return r
def polyadd(p, q):
    n = max(len(p), len(q)); return [(p[i] if i < len(p) else 0) + (q[i] if i < len(q) else 0) for i in range(n)]
def ppow(p, k):
    r = [1]
    for _ in range(k): r = polymul(r, p)
    return r

def part_X():
    # coefficient lists, lowest degree first, in b
    mm = [-1, 1]
    ids = [
        (ppow([0, 1], 5), polyadd(polymul(ppow(mm, 2), [4, 3, 2, 1]), [-4, 5])),
        (ppow([0, 1], 4), polyadd(polymul(ppow(mm, 3), [3, 1]), [3, -8, 6])),
        (polymul(ppow([0, 1], 5), ppow([-2, 1], 2)), polyadd(polymul(ppow(mm, 2), [2, 1, 0, -1, -2, 1]), [-2, 3])),
        (polymul(ppow([0, 1], 5), ppow([-2, 1], 3)), polyadd(polymul(ppow(mm, 3), [3, 3, 2, 0, -3, 1]), [3, -6, 2])),
    ]
    for i, (l, r) in enumerate(ids):
        n = max(len(l), len(r)); l += [0] * (n - len(l)); r += [0] * (n - len(r))
        print("X identity", i + 1, "holds" if l == r else "FAILS", )
    # direct J, K for b in a range (and big b via digits), plus the "begins" claims
    bad = 0
    for b in list(range(9, 400)) + [random.randint(400, 10 ** 6) for _ in range(30)]:
        m = b - 1
        if b < 400:
            J1, K1, _, _ = J_K(1, m); Jm, Km, _, _ = J_K(m - 1, m)
            if not (J1 == 0 and K1 == 7 and Jm <= 1 and Km == 7):
                L = -(-b // 5)
                if L > 8 or not (J1 == 0 and Jm <= 1):
                    bad += 1; print("X fails at b", b, J1, K1, Jm, Km)
        hs, _ = high_digits(1, m * m, b, 5); hc, _ = high_digits(1, m ** 3, b, 4)
        hs2, _ = high_digits((m - 1) ** 2, m * m, b, 5); hc2, _ = high_digits((m - 1) ** 3, m ** 3, b, 5)
        if not (hs == [0, 1, 2, 3, 4] and hc == [0, 0, 1, 3] and hs2 == [m - 2, m, 0, 1, 2] and hc2 == [m - 2, 0, 2, 3, 3]):
            bad += 1; print("X digits fail", b, hs, hc, hs2, hc2)
    print("X: failures", bad)

def part_D():
    bad = 0
    for T in range(2, 60):
        prev = 2.0
        for k in range(0, 2001):
            z = k / 2000 / T
            v = DT(T, z) if z > 0 else 1.0
            if v > prev + 1e-12: bad += 1
            prev = v
            if z > 0:
                for t in (T * 0.3, T * 0.71, T - 0.5, T):
                    if v > DT(t, z) + 1e-12: bad += 1
        for k in range(1, 500):
            z = 1 / T + k * (0.5 - 1 / T) / 500
            if DT(T, z) > 0.25 + 1e-12: bad += 1
    print("D: failures", bad)

which = sys.argv[1:] or ['X', 'Z', 'H', 'D', 'T1']
for w in which:
    {'T1': part_T1, 'Z': part_Z, 'H': part_H, 'X': part_X, 'D': part_D}[w]()
    sys.stdout.flush()
