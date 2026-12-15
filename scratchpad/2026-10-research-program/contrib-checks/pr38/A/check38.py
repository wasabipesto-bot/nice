"""Referee A, PR 38 (eight-24): own checks, written from the mathematics (no contributed code used).
Run: python3 -I check38.py PART   (PART in: valid, cex, lemma, overlap, labels, ends, margins)
Standard library only."""
import sys, math, random, cmath
from fractions import Fraction as Fr

def isprime(n):
    if n < 2: return False
    if n % 2 == 0: return n == 2
    for q in range(3, int(math.isqrt(n)) + 1, 2):
        if n % q == 0: return False
    return True

# ---------- ends by the [C12] definitions ----------
def low_digits(A, D, b, n):
    """first n b-adic digits of A/D (gcd(D,b)=1)."""
    inv = pow(D, -1, b); out = []
    for _ in range(n):
        d = (A * inv) % b; out.append(d); A = (A - d * D) // b
    return out

def J_of(x, b):
    m = b - 1; L = -(-b // 5)
    A2, D2 = x * x, m * m; A3, D3 = -x ** 3, m ** 3
    i2 = pow(D2, -1, b); i3 = pow(D3, -1, b)
    seen = set()
    for v in range(L - 1):          # adding digit index v; J = largest v' <= L-1 with first v' distinct
        d2 = (A2 * i2) % b; A2 = (A2 - d2 * D2) // b
        d3 = (A3 * i3) % b; A3 = (A3 - d3 * D3) // b
        if d2 in seen: return v
        seen.add(d2)
        if d3 in seen: return v
        seen.add(d3)
    return L - 1

def frac_digits(num, den, b, n):
    out = []
    for _ in range(n):
        num *= b; out.append(num // den); num %= den
    return out

def K_of(x, b):
    m = b - 1; L = -(-b // 5)
    n = L + 2
    s2 = frac_digits(x * x, m * m, b, n)      # s2[j-1] = digit j after point
    s3 = frac_digits(x ** 3, m ** 3, b, n)
    z2 = next(i for i, d in enumerate(s2) if d); z3 = next(i for i, d in enumerate(s3) if d)
    # forced: square digits z2+1..u-3, cube digits z3+1..u-4 (1-indexed). K = largest u <= L-1 with all distinct.
    seen = set(); best = None
    # u grows: at u, square digit u-3 (if >= z2+1) and cube digit u-4 (if >= z3+1) are added
    for u in range(1, L):
        new = []
        if u - 3 >= z2 + 1: new.append(s2[u - 4])
        if u - 4 >= z3 + 1: new.append(s3[u - 5])
        bad = False
        for d in new:
            if d in seen: bad = True; break
            seen.add(d)
        if bad: return max(u - 1, 7)
    return L - 1

def class24(P):
    m = 8 * P; out = []
    for x in range(2, m, 4):  # x = 2y, y odd
        pass
    # faster: y odd < 4P with y^3 = +-3 mod 4P; solve mod P then CRT with mod 4
    roots = {}
    for e in (1, -1):
        rs = [r for r in range(P) if (r * r * r - 3 * e) % P == 0] if P < 2000 else cube_roots(3 * e % P, P)
        for r in rs:
            for y4 in (1, 3):
                if (y4 ** 3 - 3 * e) % 4: continue
                y = (r * 4 * pow(4, -1, P) + y4 * P * pow(P, -1, 4)) % (4 * P)
                assert (y ** 3 - 3 * e) % (4 * P) == 0 and y % 2 == 1
                out.append((2 * y, e))
    return sorted(out)

def cube_roots(t, P):
    # brute force over a generator-free method: P ~ 4e5, a direct scan is fine
    return [r for r in range(1, P) if pow(r, 3, P) == t]

# ---------- parts ----------
def part_valid():
    for b, x, kind, end in [(170153, 71674, 'K', 8372), (310137, 2010, 'J', 18292), (250025, 10890, 'K', 12085),
                            (120105, 100006, 'K', 8453), (200105, 200102, 'J', 25011), (310137, 84478, 'J', 25106)]:
        got = J_of(x, b) if kind == 'J' else K_of(x, b)
        print('valid', b, x, kind, 'expect', end, 'got', got, 'OK' if got == end else 'MISMATCH')

def part_cex():
    P = 10007; N = 2 * P; H, S, R = 10006, 1667, 5003; sp = P + 2
    def cdist(z): z %= N; return min(z, N - z)
    cnt = 0; X0 = 0; X1 = 0
    Qres = {}
    for k in range(-H + 1, H):
        q = (k * (k - 1) + 1) % N; Qres[q] = Qres.get(q, 0) + (H - abs(k))
    for p in range(-S + 1, S):
        u = (p * sp) % N; w = (S - abs(p)) * max(0, R - cdist(u))
        X0 += w; X1 += w * (-1) ** u
        cnt += w * Qres.get(u, 0)
    main1 = Fr(H * H * X0, N)
    err = math.sqrt(P) * H * S * R
    print('cex count', cnt, 'S2R*M0', X0, 'S2R*M1', X1, 'one-term main', float(main1), 'err', err,
          'one-term main > err:', main1 > err, ' two-term main', Fr(H * H * (X0 - X1), N))

def lemma_count(P, H, S, R, k0, p0, z0, c, sp, Y, a, C0):
    N = 2 * P
    def cdist(z): z %= N; return min(z, N - z)
    Qres = {}
    for k in range(k0 - H + 1, k0 + H):
        q = (Y * k * (k - 1) + a * k + C0) % N; Qres[q] = Qres.get(q, 0) + (H - abs(k - k0))
    W = 0; X0 = 0; X1 = 0
    for p in range(p0 - S + 1, p0 + S):
        u = (c + p * sp) % N; w = (S - abs(p - p0)) * max(0, R - cdist(u - z0))
        X0 += w; X1 += w * (1 if u % 2 == 0 else -1)
        W += w * Qres.get(u, 0)
    main = Fr(H * H, N) * (X0 + (X1 * (-1) ** C0 if a % 2 == 0 else 0))
    return W, main, X0, X1

def part_lemma():
    rnd = random.Random(38); worst = 0; n = 0
    for P in [p for p in range(53, 400) if isprime(p)]:
        N = 2 * P
        for _ in range(6):
            H = 2 * rnd.randint(1, P // 2); S = rnd.randint(1, P); R = rnd.randint(1, P)
            Y = rnd.randint(1, 10 ** 6)
            if Y % P == 0: continue
            sp = rnd.randrange(1, N, 2)
            if math.gcd(sp, N) != 1: continue
            a = rnd.randint(-50, 50); C0 = rnd.randint(-50, 50)
            W, main, X0, X1 = lemma_count(P, H, S, R, rnd.randint(-99, 99), rnd.randint(-99, 99),
                                          rnd.randrange(N), rnd.randrange(N), sp, Y, a, C0)
            r = abs(float(W - main)) / (math.sqrt(P) * H * S * R); worst = max(worst, r); n += 1
    print('lemma: cases', n, 'max |W-main|/(sqrt(P)HSR) =', worst, 'OK' if worst <= 1 else 'FAIL')

def DS(S, t):
    s = math.sin(math.pi * t)
    if abs(s) < 1e-15: return 1.0
    return (math.sin(math.pi * S * t) / (S * s)) ** 2

def part_overlap():
    # (2): exact M0, M1 (Fractions) vs the bound, random small cases meeting the hypotheses
    rnd = random.Random(381); n = 0; bad = 0; tight = 1e9
    for P in [p for p in range(2003, 2400) if isprime(p)][:20]:
        N = 2 * P
        for _ in range(4):
            sp = rnd.randrange(1, N, 2)
            if sp % P == 0: continue
            J = rnd.randint(1, N // 1000); V0 = min(min(abs((r * sp) % P), P - (r * sp) % P)
                                                    for r in range(1, J + 1))
            V = rnd.randint(1, max(1, min(V0, N // 1000)))
            if V > V0: continue
            S = rnd.randint(P // 4, P); R = rnd.randint(P // 10, P)
            c = rnd.randrange(N); z0 = rnd.randrange(N); p0 = rnd.randint(-50, 50)
            def cdist(z): z %= N; return min(z, N - z)
            X0 = 0; X1 = 0
            for p in range(p0 - S + 1, p0 + S):
                u = (c + p * sp) % N; w = (S - abs(p - p0)) * max(0, R - cdist(u - z0))
                X0 += w; X1 += w * (1 if u % 2 == 0 else -1)
            lhs = Fr(X0 - abs(X1), S * S * R)
            rhs = Fr(R, N) - (N / (3.14 * S * V)) ** 2 - 1 / S ** 2 - 2 * N * N / (3.14 ** 2 * R * S * J * J)
            n += 1
            if float(lhs) < rhs: bad += 1; print('overlap FAIL', P, sp, J, V, S, R, float(lhs), rhs)
            tight = min(tight, float(lhs) - rhs)
    print('overlap: cases', n, 'failures', bad, 'min slack', tight)
    # the per-r small-frequency step: D_S(t1)+D_S(t1+1/2) <= (N/(3.14 S V))^2 + 1/S^2 ... checked as
    # (1/sin^2 x + 1/cos^2 x) <= (1/(3.14 t0))^2 + 1 for t0 <= .001, x in [pi t0, pi/2 - pi t0]
    worst = -1e9
    for t0 in [1e-6, 1e-5, 1e-4, 5e-4, 1e-3]:
        for i in range(2001):
            t = t0 + (0.5 - 2 * t0) * i / 2000
            f = 1 / math.sin(math.pi * t) ** 2 + 1 / math.cos(math.pi * t) ** 2
            worst = max(worst, f - ((1 / (3.14 * t0)) ** 2 + 1))
    print('small-r pair step: max of (1/sin^2+1/cos^2) - ((1/(3.14 t0))^2+1) =', worst, '(<= 0 needed)')

def sq_low(x, b, n): return low_digits(x * x, (b - 1) ** 2, b, n)
def cu_low(x, b, n): return low_digits(-x ** 3, (b - 1) ** 3, b, n)

def part_labels(P):
    # sec 2 label formulas against direct digits, both ends, every class digit, positions up to E0
    m = 8 * P; b = m + 1; N = 2 * P; E0 = 4000
    for x, e in class24(P):
        y = x // 2; Y = y ** 3; a = (Y - 3 * e) // (4 * P); assert Y == 4 * P * a + 3 * e
        s = (x * x) % m; B2 = (x * x) // m; sp = y * y; assert s % 4 == 0 and s // 4 == sp % N
        sl = sq_low(x, b, E0); cl = cu_low(x, b, E0)
        sh = frac_digits(x * x, m * m, b, E0); ch = frac_digits(x ** 3, m ** 3, b, E0)
        def D(k):
            num = 32 * Y * k * (k - 1) * P * P + 8 * Y * k * P + Y      # F(k) * 8P^2
            return (b * (num % (64 * P ** 3))) // (64 * P ** 3)
        bad = 0
        for end in ('low', 'high'):
            t = (s - B2 - 1) if end == 'low' else (B2 - s)
            c, rho = divmod(t, 4); sig = s // 4 if end == 'low' else N - s // 4
            assert 0 <= rho < 4 and 1 <= sig < N
            for p in range(2, E0 - 3):
                u = (c + p * sp) % N; lab = 4 * u + rho + (1 if u >= sig else 0)
                direct = sl[p] if end == 'low' else sh[p - 1]
                if lab != direct: bad += 1
        for j in range(E0 - 1):
            if D(-j - 1) != cl[j]: bad += 1
        for j in range(1, E0 - 1):
            if D(j - 1) != ch[j - 1]: bad += 1
        print('labels P', P, 'x', x, 'eps', e, 'a parity', a % 2, 'mismatches', bad)

def part_hit(P, trials=20000):
    # sec 2 arc claim: for random k, C0, centre data: if Q(k) mod N lifted lies in the arc (3) built from the actual
    # d(k) range (here: the single value d(k), the extreme case d- = min(0,d), d+ = max(0,d)), then D(k) = label.
    m = 8 * P; b = m + 1; N = 2 * P; rnd = random.Random(P); hits = 0; bad = 0
    for x, e in class24(P):
        y = x // 2; Y = y ** 3; a = (Y - 3 * e) // (4 * P)
        s = (x * x) % m; B2 = (x * x) // m
        for end in ('low', 'high'):
            t = (s - B2 - 1) if end == 'low' else (B2 - s)
            c, rho = divmod(t, 4); sig = s // 4 if end == 'low' else N - s // 4
            for _ in range(trials):
                k = rnd.randint(-2 * P, 2 * P); C0 = rnd.randint(-3, 3) + (Y * 0)
                # choose C0 so that d(k) is near 0: d = 3ek/P + Y/(8P^2) - rho - 1 + sig/N - 4C0
                d0 = Fr(3 * e * k, P) + Fr(Y, 8 * P * P) - rho - 1 + Fr(sig, N)
                C0 = math.floor((d0 + 2) / 4) + rnd.choice((0, 0, 0, 1, -1))
                d = d0 - 4 * C0
                dm, dp = min(Fr(0), d), max(Fr(0), d)
                if dp - dm >= 1: continue
                z = (Y * k * (k - 1) + a * k + C0) % N
                zl = z if z >= sig else z + N
                lo = sig - N * dm + 4; hi = sig + N - N * dp - 4
                if not (lo <= zl <= hi): continue
                hits += 1
                num = 32 * Y * k * (k - 1) * P * P + 8 * Y * k * P + Y
                Dk = (b * (num % (64 * P ** 3))) // (64 * P ** 3)
                lab = 4 * z + rho + (1 if z >= sig else 0)
                if Dk != lab: bad += 1
    print('hit P', P, 'tested in-arc cases', hits, 'mismatches', bad)

def part_ends(Ps):
    for P in Ps:
        m = 8 * P; b = m + 1
        bound = min(Fr(13 * m, 100), Fr(m, 12) + 12 * P ** 0.75)
        for x, e in class24(P):
            Jx = J_of(x, b); Kx = K_of(x, b)
            print('ends P', P, 'x', x, 'x^3 mod 4m =', 24 * e, 'J', Jx, 'K', Kx, 'J/m %.5f K/m %.5f' % (Jx / m, Kx / m),
                  'bound %.0f' % float(bound), 'OK' if max(Jx, Kx) < bound else 'VIOLATION', flush=True)

def part_margins():
    from decimal import Decimal as Dd, getcontext
    getcontext().prec = 50
    # crossover m/12 + 12 P^(3/4) < 13m/100  <=>  12 P^(3/4) < (26/25 - 2/3) P = (28/75) P <=> P^(1/4) > 900/28
    t = Fr(900, 28); print('crossover: P^(1/4) >', t, '= %.6f' % float(t), ' P >', float(t ** 4))
    P = math.ceil(float(t ** 4)) - 2
    while not (12 * P ** 0.75 < Fr(28, 75) * P): P += 1
    print('first integer P with 12P^(3/4) < 28P/75 (float check):', P)
    # sec 3 fixed bound at P = 400,000 (smallest allowed; the left side of (1) increases with P)
    P = 400000; N = 2 * P
    H = int(Fr(4665, 100000) * P); H -= H % 2; S = int(Fr(5199, 10000) * P); R = int(Fr(2798, 10000) * P); J = V = 33
    E = math.ceil(Fr(104, 100) * P)
    print('fixed: H S R', H, S, R, 'E', E, '2S-1 <= E-4', 2 * S - 1 <= E - 4, '2H+7<E', 2 * H + 7 < E)
    dk0 = max(Fr(0), 2 - Fr(3 * (E - 7 - 2 * H), 2 * P)) + Fr(3, P); D = Fr(3 * H, P)
    span = max(2 * D, dk0 + D); arc = N - N * span - 8
    print('  |d(k0)| <=', float(dk0), 'span', float(span), 'arc length', float(arc), '2R', 2 * R, arc > 2 * R)
    print('  separation 10*33^3 =', 10 * 33 ** 3, '< P', 10 * 33 ** 3 < P)
    lo = Fr(R, N) - (N / (3.14 * S * V)) ** 2 - 1 / S ** 2 - 2 * N * N / (3.14 ** 2 * R * S * J * J)
    lhs1 = H / P * S / P * lo * math.sqrt(P) / 2
    print('  M0-|M1| >=', float(lo), ' left side of (1) =', lhs1)
    for P in (400009, 1067000, 10 ** 7, 10 ** 9):
        N = 2 * P; tt = P ** 0.25; U = tt ** 3
        H = int(1.5 * U); H -= H % 2; S = P // 3; R = int(8.995 * U); J = V = int(tt)
        E = math.ceil(2 * P / 3 + 12 * U)
        dk0 = max(0, 2 - 3 * (E - 7 - 2 * H) / (2 * P)) + 3 / P; D = 3 * H / P
        span = max(2 * D, dk0 + D); arc = N - N * span - 8
        lo = R / N - (N / (3.14 * S * V)) ** 2 - 1 / S ** 2 - 2 * N * N / (3.14 ** 2 * R * S * J * J)
        lhs1 = H / P * S / P * lo * math.sqrt(P) / 2
        print('sublinear P', P, 'span %.6f' % span, 'arc-2R %.1f' % (arc - 2 * R), 'sep', V ** 3 + 9 * J ** 3 < P,
              'supports', 2 * S - 1 <= E - 4, 'left side of (1) %.5f' % lhs1)

if __name__ == '__main__':
    part = sys.argv[1]
    if part == 'valid': part_valid()
    elif part == 'cex': part_cex()
    elif part == 'lemma': part_lemma()
    elif part == 'overlap': part_overlap()
    elif part == 'labels': [part_labels(int(a)) for a in sys.argv[2:]]
    elif part == 'hit': [part_hit(int(a)) for a in sys.argv[2:]]
    elif part == 'ends': part_ends([int(a) for a in sys.argv[2:]])
    elif part == 'margins': part_margins()
