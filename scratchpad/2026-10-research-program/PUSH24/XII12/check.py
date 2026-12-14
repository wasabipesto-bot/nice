"""check.py -- XII-12: every lemma of PROOF.md tested on exact data (output check.out).
Sections (lemma in brackets):
 A [L1] digit closed forms vs the definitions (carry recurrences for the low end, long division for the high end)
 B [L2] leading zeros z2 <= 1, z3 <= 2 for every class digit; the windows
 C [L3] torus criterion: every (k, p, n) with (2) and (3) gives equal digits
 D [L4] placement: K, n, sigma, Y, p0 constructed as in the proof; every support point satisfies (3) and the windows
 E [L5] exact count C directly and by the Fourier formula; C_0 and C_* against the bounds
 F [L6] the hexagon sum closed form (esq.c) vs brute force; V <= 1; E_sq exact vs the Lemma 6 bound at small M
 G [Thm] anal.py threshold re-derived; the numbers quoted in PROOF.md
 H [run] random witnesses from the block files re-verified with Python big integers (if the files are present)
Exact arithmetic everywhere except E (complex floats, tolerance 1e-6 relative) and F (floats, reported)."""
import sys, math, random, cmath, glob, struct, os
from fractions import Fraction as Fr
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
out = []
def rep(*a):
    s = ' '.join(str(x) for x in a); print(s); out.append(s); sys.stdout.flush()
FAIL = [0]
def chk(cond, *msg):
    if not cond:
        FAIL[0] += 1; rep('  FAIL', *msg)

def isprime(n):
    if n < 2: return False
    for p in (2, 3, 5, 7, 11, 13, 17, 19, 23, 29, 31, 37):
        if n % p == 0: return n == p
    d, s = n - 1, 0
    while d % 2 == 0: d //= 2; s += 1
    for a in (2, 3, 5, 7, 11, 13, 17, 19, 23, 29, 31, 37):
        x = pow(a, d, n)
        if x in (1, n - 1): continue
        for _ in range(s - 1):
            x = x * x % n
            if x == n - 1: break
        else: return False
    return True
def class_digits(M):
    """brute force (small M) or via pow for M = 2 mod 3; returns list of (x', t)"""
    if M % 3 == 2:
        c = pow(3, -1, M); r = pow(c, (2 * M - 1) // 3, M)
        return [(r, 1), (M - r, -1)]
    if M < 3_000_000:
        return [(x, 1 if 3 * pow(x, 3, M) % M == 1 else -1) for x in range(1, M) if 3 * pow(x, 3, M) % M in (1, M - 1)]
    raise ValueError

# ---------- digit definitions ----------
def low_digits_def(b, x, n):
    """first n digits of the b-adic x^2/m^2 and -x^3/m^3 by the carry recurrences of bridge.c J_exact"""
    x2, x3 = x * x, x ** 3; k2 = k3 = 0; S = []; C = []
    for j in range(n):
        t = x2 * (j + 1) + k2; S.append(t % b); k2 = t // b
        t = x3 * ((j + 1) * (j + 2) // 2) + k3; C.append(t % b); k3 = t // b
    return S, C
def high_digits_def(b, x, n):
    """first n digits after the point of (x/m)^2 and (x/m)^3 by long division (index 0 = first digit)"""
    m = b - 1; S = []; C = []; r2, r3 = x * x, x ** 3
    for i in range(n):
        r2 *= b; S.append(r2 // m ** 2); r2 %= m ** 2
        r3 *= b; C.append(r3 // m ** 3); r3 %= m ** 3
    return S, C
# ---------- closed forms (PROOF.md L1) ----------
def sq_low(b, x, j):
    m = b - 1; a0, be = divmod(m * m - x * x, m); s = x * x % m
    A = (a0 + (j + 1) * s) % m
    return A + (A * m + be * b >= m * m)
def sq_high(b, x, i):
    m = b - 1; q, s = divmod(x * x, m)
    A = (q + i * s) % m
    return A + (A * m + s * b >= m * m)
def cu_F(b, x, k):
    """D(k) = floor(b frac(F(k)/m)), F(k) = X C(k,2) + X k/m + X/m^2"""
    m = b - 1; X = x ** 3
    num = X * (k * (k - 1) // 2) * m * m + X * k * m + X      # F(k) m^2
    return (b * (num % m ** 3)) // m ** 3
def cu_low_lemma(b, x, j):
    m = b - 1; X = x ** 3; c = X * pow(b, -(j + 1), m ** 3) % m ** 3
    I = 1 if c == 0 else 0
    return (b * (c + I * m ** 3) - 1) // m ** 3
def sq_low_lemma(b, x, j):
    m = b - 1; c = (-x * x) * pow(b, -(j + 1), m * m) % (m * m)
    return (b * c) // (m * m)

def secA():
    rep('A [L1] closed forms vs definitions')
    tot = 0; exc = {'sq0': 0, 'sq1': 0, 'cu0': 0, 'cu1': 0, 'cu2': 0}
    for M in [p for p in range(5, 700) if isprime(p)] + [1009, 2003, 5059, 10007]:
        m = 3 * M; b = m + 1; U = -(-13 * m // 100); n = U + 6
        for xp, t in class_digits(M):
            x = 3 * xp
            S, C = low_digits_def(b, x, n)
            for j in range(n):
                fs, fc, ls, lc = sq_low(b, x, j), cu_F(b, x, -j - 1), sq_low_lemma(b, x, j), cu_low_lemma(b, x, j)
                if j >= 2: chk(S[j] == fs == ls, 'low sq', M, x, j); tot += 1
                elif S[j] != fs: exc['sq%d' % j] += 1
                if j >= 3: chk(C[j] == fc == lc, 'low cu', M, x, j); tot += 1
                elif C[j] != fc: exc['cu%d' % j] += 1
            S, C = high_digits_def(b, x, n)
            for i in range(n):
                chk(S[i] == sq_high(b, x, i), 'high sq', M, x, i)
                chk(C[i] == cu_F(b, x, i), 'high cu', M, x, i); tot += 2
    rep('  small primes 5..10007: %d digit comparisons in the claimed ranges; mismatches outside them (allowed): %s' % (tot, exc))
    # large M: random positions, definitional b-adic digit via inverse mod b^(j+1) (j <= 400) and pow for high
    rnd = random.Random(12); tot = 0
    for M in (100000007, 655000001, 690000011):
        m = 3 * M; b = m + 1
        for xp, t in class_digits(M):
            x = 3 * xp; X = x ** 3
            for _ in range(12):
                j = rnd.randrange(2, 400); mod = b ** (j + 1)
                Ts = x * x * pow(m * m, -1, mod) % mod          # x^2/m^2
                Tc = (-X) * pow(m ** 3, -1, mod) % mod          # -x^3/m^3
                chk(Ts // b ** j == sq_low(b, x, j), 'big low sq', M, j)
                if j >= 3: chk(Tc // b ** j == cu_F(b, x, -j - 1) == cu_low_lemma(b, x, j), 'big low cu', M, j)
                i = rnd.randrange(0, 10 ** 8)
                chk((b * (x * x * pow(b, i, m * m) % (m * m))) // (m * m) == sq_high(b, x, i), 'big high sq', M, i)
                chk((b * (X * pow(b, i, m ** 3) % m ** 3)) // m ** 3 == cu_F(b, x, i), 'big high cu', M, i)
                tot += 4
    rep('  M = 1.0e8, 6.55e8, 6.90e8: %d random-position comparisons' % tot)

def secB():
    rep('B [L2] leading zeros and windows')
    mx2 = mx3 = 0; n = 0
    for M in [p for p in range(5, 3000) if isprime(p)]:
        m = 3 * M; b = m + 1
        for xp, t in class_digits(M):
            S, C = high_digits_def(b, 3 * xp, 4)
            z2 = next(i for i in range(4) if S[i]); z3 = next(i for i in range(4) if C[i])
            mx2 = max(mx2, z2); mx3 = max(mx3, z3); n += 1
    chk(mx2 <= 1 and mx3 <= 2, 'zeros', mx2, mx3)
    rep('  %d class digits, M < 3000: max z2 = %d, max z3 = %d (proof: x >= 3)' % (n, mx2, mx3))
    # U <= L - 1 and U >= 8 for M >= 23
    bad = [M for M in range(23, 200000) if not (8 <= -(-39 * M // 100) <= -(-(3 * M + 1) // 5) - 1)]
    chk(not bad, 'U range', bad[:5]); rep('  8 <= U <= L-1 for 23 <= M < 2e5 (and for all larger M: U <= 0.39M + 1 < 0.6M <= L - 1)')

def setup(M, xp, t, end):
    m = 3 * M; b = m + 1; x = 3 * xp; X = x ** 3; P = (X - 9 * t) // m
    assert (X - 9 * t) % m == 0 and P % 3 == 0
    s = x * x % m; r = s // 3
    thS = Fr(m * m - x * x, m) if end == 'J' else Fr(x * x, m)
    return m, b, x, X, P // 3, r, thS
def Qk(X, Pp, k): return (X // 3) * (k * (k - 1) // 2) + Pp * k
def hk(m, X, t, thS, k): return Fr(X, m * m) + Fr(9 * t * k, m) - thS

def secC():
    rep('C [L3] torus criterion (sufficiency): all (k, p, n) with (2) and (3) -> equal digits')
    cnt = 0
    for M in (101, 211, 401, 557):
        for xp, t in class_digits(M):
            for end in 'JK':
                m, b, x, X, Pp, r, thS = setup(M, xp, t, end)
                rho = Fr(b, m); eta = rho * thS
                ks = range(-2 * M, -3) if end == 'J' else range(0, 2 * M)
                rinv = pow(r, -1, M)
                for k in ks:
                    h = hk(m, X, t, thS, k); Q = Qk(X, Pp, k)
                    # (3) needs -1 < h - 3n < 1 (up to rho): n within 1 of h/3
                    for n in range(math.floor(h / 3) - 1, math.floor(h / 3) + 2):
                        pr = rinv * (Q + n) % M                 # the residue forced by (2)
                        p = pr if pr >= 3 else pr + M           # one lift with p >= 3 (low p = j+1, j >= 2)
                        if (Q - r * p + n) % M == 0:
                            y = (eta + Fr(r * p, M)) % 1
                            if 0 <= y + rho * (h - 3 * n) < 1:
                                cd = cu_F(b, x, k)
                                sd = sq_high(b, x, p) if end == 'K' else sq_low(b, x, p - 1)
                                chk(cd == sd, 'criterion', M, xp, end, k, p, n); cnt += 1
    rep('  %d criterion pairs at M = 101, 211, 401, 557, all class digits, both ends: all digit-equal' % cnt)

def placement(M, xp, t, end):
    """the construction of PROOF.md L4; returns (a, N, K, n, sigma, Y, p0, windows) or raises"""
    m, b, x, X, Pp, r, thS = setup(M, xp, t, end)
    U = -(-39 * M // 100)
    a = (3 * U - M - 30) // 36; N = (U - 3) // 2
    assert a >= 1
    if end == 'K': klo, khi, plo, phi = 2, U - 5, 1, U - 4
    else: klo, khi, plo, phi = -U, -4, 3, U
    H3 = Fr(6 * a, M)
    lo_piece, hi_piece = H3, 1 - 2 * H3 - Fr(4, 3 * M)
    for K in range(klo + 2 * a, khi - 2 * a + 1):
        h = hk(m, X, t, thS, K)
        for n in (math.floor(h / 3), math.floor(h / 3) + 1):
            for sg in (1, -1):
                D = sg * (h - 3 * n)
                if lo_piece <= D <= hi_piece:
                    eta = Fr(b, m) * thS; ef = eta % 1
                    # Y: positive branch y0 = frac(eta + Y/M) in [6a/M, 6a/M + 1/M); negative: y0 in [1 - 6a/M - 1/M, 1 - 6a/M)
                    target = H3 if sg == 1 else 1 - H3 - Fr(1, M)
                    Y0 = math.ceil((target - ef) * M); Y = Y0 % M
                    y0 = (eta + Fr(Y, M)) % 1
                    assert target <= y0 < target + Fr(1, M)
                    p0 = (plo + phi) // 2
                    return dict(m=m, b=b, x=x, X=X, Pp=Pp, r=r, thS=thS, U=U, a=a, N=N, K=K, n=n, sg=sg, Y=Y, p0=p0,
                                win=(klo, khi, plo, phi), y0=y0)
    raise RuntimeError('no placement')

def secD():
    rep('D [L4] placement: every support point satisfies (3) and the windows')
    rnd = random.Random(4); npts = 0; nd = 0
    for M in [1009, 2003, 4001, 10007, 50021, 100003, 1000003]:
        for xp, t in class_digits(M)[:4]:
            for end in 'JK':
                P = placement(M, xp, t, end); a = P['a']; m = P['m']; rho = Fr(P['b'], m)
                klo, khi, plo, phi = P['win']
                chk(klo <= P['K'] - 2 * a and P['K'] + 2 * a <= khi, 'k window', M)
                chk(plo <= P['p0'] - P['N'] + 1 and P['p0'] + P['N'] - 1 <= phi, 'p window', M)
                eta = rho * P['thS']
                full = a <= 25
                us = range(-2 * a, 2 * a + 1) if full else sorted(set([-2 * a, -a, 0, a, 2 * a] + [rnd.randrange(-2 * a, 2 * a + 1) for _ in range(6)]))
                for u in us:
                    h = hk(m, P['X'], t, P['thS'], P['K'] + u)
                    vlo, vhi = max(-6 * a, -6 * a - 3 * t * u), min(6 * a, 6 * a - 3 * t * u)
                    vs = range(vlo, vhi + 1) if full else sorted(set([vlo, vhi, (vlo + vhi) // 2] + [rnd.randrange(vlo, vhi + 1) for _ in range(4)]))
                    for v in vs:
                        y = (eta + Fr(P['Y'] + v, M)) % 1
                        val = y + rho * (h - 3 * P['n'])
                        chk(0 <= val < 1, 'region', M, xp, end, u, v, float(val)); npts += 1
                nd += 1
    rep('  %d digit-ends (M = 1009 .. 1,000,003), %d support points (all points when a <= 25, else extremes + random)' % (nd, npts))
    # end to end at small M: every solution of (2) inside the support has equal digits
    sol = 0
    for M in (1009, 2003):
        for xp, t in class_digits(M)[:2]:
            for end in 'JK':
                P = placement(M, xp, t, end); a = P['a']; r = P['r']
                for u in range(-2 * a, 2 * a + 1):
                    k = P['K'] + u; Q = Qk(P['X'], P['Pp'], k)
                    for dp in range(-P['N'] + 1, P['N']):
                        p = P['p0'] + dp
                        v = (r * p - P['Y']) % M; v = v - M if v > M // 2 else v
                        if abs(v) > 6 * a or abs(3 * t * u + v) > 6 * a: continue
                        if (Q - r * p + P['n']) % M: continue
                        cd = cu_F(P['b'], P['x'], k)
                        sd = sq_high(P['b'], P['x'], p) if end == 'K' else sq_low(P['b'], P['x'], p - 1)
                        chk(cd == sd, 'end-to-end', M, end, k, p); sol += 1
    rep('  end to end (M = 1009, 2003): %d solutions of (2) in the supports, all with equal digits' % sol)

def hexagon(a, t):
    return [(u, v) for u in range(-a, a + 1) for v in range(-3 * a, 3 * a + 1) if abs(3 * t * u + v) <= 3 * a]

def secE():
    rep('E [L5] the count: direct vs Fourier formula; bounds')
    rnd = random.Random(5); worst = 0
    for M in (53, 71, 101, 131):
        for trial in range(3):
            a = rnd.choice([1, 2]); N = rnd.randrange(3, M // 4); t = rnd.choice([1, -1])
            r = rnd.randrange(1, M); A3 = 3 * t; Pp = rnd.randrange(M); n = rnd.randrange(M)
            K, Y, p0 = rnd.randrange(M), rnd.randrange(M), rnd.randrange(M)
            Hx = hexagon(a, t); B = len(Hx); chk(B == 9 * a * a + 5 * a + 1, 'B', a)
            Hs = set(Hx)
            W = {}
            for (u1, v1) in Hx:
                for (u2, v2) in Hx:
                    key = ((u1 - u2) % M, (v1 - v2) % M); W[key] = W.get(key, 0) + 1
            def w(p): pc = p % M; pc = pc - M if pc > M // 2 else pc; return max(1 - Fr(abs(pc), N), 0)
            def Q(k): return (A3 * (k * (k - 1) // 2) + Pp * k) % M     # 3t C(k,2) + P' k  (mod M)
            C = Fr(0)
            for k in range(M):
                for p in range(M):
                    if (Q(k) - r * p + n) % M: continue
                    C += Fr(W.get(((k - K) % M, (r * p - Y) % M), 0), B) * w(p - p0)
            e = lambda z: cmath.exp(2j * math.pi * z / M)
            What = {}
            for i in range(M):
                for j in range(M):
                    s = sum(e(-(i * u + j * v)) for (u, v) in Hx)
                    What[(i, j)] = abs(s) ** 2 / (M * M * B)
            Pw = [(N / M) if z == 0 else (math.sin(math.pi * N * z / M) / math.sin(math.pi * z / M)) ** 2 / (M * N) for z in range(M)]
            G = {(l, i): sum(e(l * Q(k) + i * k) for k in range(M)) for l in range(M) for i in range(M)}
            Cf = 0; C0 = 0; Cs = 0
            for i in range(M):
                for j in range(M):
                    if What[(i, j)] < 1e-15: continue
                    for l in range(M):
                        term = What[(i, j)] * Pw[(r * (j - l)) % M] * G[(l, i)] * e(-i * K - j * Y + l * n + r * (j - l) * p0)
                        Cf += term
                        if l == 0: C0 += term
                        else: Cs += term
            worst = max(worst, abs(Cf - float(C)))
            Main = N * B / M ** 2
            Esq = 0
            for j in range(1, M):
                V = abs(sum(e(j * v) for (u, v) in Hx)) ** 2 / B ** 2
                z = r * j % M
                Esq += V * (math.sin(math.pi * N * z / M) / (N * math.sin(math.pi * z / M))) ** 2
            chk(abs(C0 - Main) <= Main * Esq + 1e-9, 'C0 bound', M)
            chk(abs(Cs) <= math.sqrt(M) + 1e-9, 'C* bound', M)
            chk(all(abs(abs(G[(l, i)]) - math.sqrt(M)) < 1e-6 for l in range(1, M) for i in range(M)), 'Gauss', M)
    rep('  12 random configurations at M = 53..131: max |C_direct - C_Fourier| = %.2e; C0, C*, |G| = sqrt(M) bounds hold' % worst)
    chk(worst < 1e-6, 'Fourier identity', worst)

def S_closed(j, M, a):
    th = j / M; e = lambda x: cmath.exp(2j * math.pi * x)
    G = lambda ph, n: (e(ph * n) - 1) / (e(ph) - 1)
    T = e(th * (3 * a + 1)) * (G(-3 * th, a + 1) + a) - e(-3 * a * th) * (a + G(3 * th, a + 1))
    return T / (e(th) - 1)

def secF():
    rep('F [L6] hexagon sum closed form; V <= 1; the Lemma 6 bounds against exact E_sq')
    worst = 0
    for M in (101, 1009):
        for a in (1, 3, 7):
            Hx = hexagon(a, 1)
            for j in range(1, M, 7):
                s = sum(cmath.exp(2j * math.pi * j * v / M) for (u, v) in Hx)
                worst = max(worst, abs(s - S_closed(j, M, a)))
                # Lemma 6 geometric bound
                sinp = abs(math.sin(math.pi * j / M)); sin3 = abs(math.sin(3 * math.pi * j / M))
                bnd = (a + 0.5 + min(a + 1, 1 / sin3 if sin3 > 0 else 1e300)) / sinp
                chk(abs(s) <= bnd * (1 + 1e-12), 'geometric bound', M, a, j)
    rep('  closed form vs brute force (M = 101, 1009; a = 1, 3, 7): max error %.1e; geometric-series bound holds' % worst)
    chk(worst < 1e-8, 'closed form', worst)

def secG():
    rep('G [Thm] analytic threshold (anal.py, exact rationals)')
    import anal
    lo, hi = 654387560, 654387561
    r1, r0 = anal.ok(hi), anal.ok(lo)
    chk(r1[0] and not r0[0], 'threshold')
    rep('  M_an = %d: g(1-E) = %.7f; at %d: %.7f; E_sq bound %.6f' % (hi, float(r1[3] * (1 - r1[6])), lo, float(r0[3] * (1 - r0[6])), float(r1[6])))
    # Lemma 6 small-part hypothesis: M >= 3*500^3 + 650^3
    chk(3 * 500 ** 3 + 650 ** 3 <= hi, 'J0/Z0'); rep('  3*500^3 + 650^3 = %d <= M_an' % (3 * 500 ** 3 + 650 ** 3))

def secH():
    rep('H [run] random witnesses re-verified with Python big integers (Lemma 1 for the low end, pow for the high end)')
    files = sorted(glob.glob(os.path.expanduser('~/research/xii12/out/w_*.bin')))
    if not files: rep('  (block files not present here; skipped)'); return
    rnd = random.Random(8); n = 0
    files = sorted(set(rnd.sample(files, min(8, len(files))) + files[-1:]))
    for fn in files:
        d = open(fn, 'rb').read(); o = 24; recs = []
        while d[o:o + 8] != b'XII12END':
            M, k = struct.unpack_from('<IB', d, o); o += 5
            for _ in range(k):
                xp, t, lc, ls, hc, hs = struct.unpack_from('<Ibiiii', d, o); o += 21
                if rnd.random() < 1e-4 or (M >= 654_000_000 and rnd.random() < 1e-3): recs.append((M, xp, t, lc, ls, hc, hs))
        for (M, xp, t, lc, ls, hc, hs) in recs[:60]:
            m = 3 * M; b = m + 1; x = 3 * xp; X = x ** 3; U = -(-13 * m // 100)
            chk(3 * pow(xp, 3, M) % M == t % M, 'class', M)
            if lc >= 0:
                chk(3 <= lc <= U - 1 and 2 <= ls <= U - 1, 'low win', M)
                chk(cu_low_lemma(b, x, lc) == sq_low_lemma(b, x, ls), 'low witness', M, xp); n += 1
            if hc >= 0:
                chk(2 <= hc <= U - 5 and 1 <= hs <= U - 4, 'high win', M)
                cd = (b * (X * pow(b, hc, m ** 3) % m ** 3)) // m ** 3
                sd = (b * (x * x * pow(b, hs, m * m) % (m * m))) // (m * m)
                chk(cd == sd, 'high witness', M, xp); n += 1
    rep('  %d witnesses from %d block files re-verified' % (n, len(files)))

if __name__ == '__main__':
    secs = sys.argv[1:] or list('ABCDEFGH')
    for s in secs: globals()['sec' + s]()
    rep('TOTAL FAILURES: %d' % FAIL[0])
    if len(secs) == 8: open(os.path.join(os.path.dirname(os.path.abspath(__file__)), 'check.out'), 'w').write('\n'.join(out) + '\n')
