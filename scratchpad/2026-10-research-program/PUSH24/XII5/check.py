"""XII-5 checks for PROOF.md.  Parts A-K (letters cited in PROOF.md).  Exit 0 iff every PASS/FAIL test passes.
Run: nice -n 19 timeout 300 python3 -I check.py [part letters]   (output in check.out)
Exact integer/Fraction arithmetic for digits and residues; double precision for Fourier quantities."""
import sys, os, random, time, cmath
from math import gcd, sqrt, pi, sin, cos, floor, ceil, asin, isqrt
from fractions import Fraction
sys.path.append(os.path.dirname(os.path.abspath(__file__)))
from lib5 import *

PARTS = sys.argv[1] if len(sys.argv) > 1 else 'ABCDEFGHIJK'
FAILS = []
def check(name, ok, info=''):
    print(('PASS ' if ok else 'FAIL ') + name + (('  ' + info) if info else ''))
    if not ok:
        FAILS.append(name)
rnd = random.Random(20261212)
def ef(num, den):            # e(num/den), exact reduction mod 1 first
    return cmath.exp(2j * pi * ((num % den) / den))

# ------------------------------------------------------------------------------------------------ A. minorant
if 'A' in PARTS:
    print('== A. minorant f = sinc^2(2z)/(1-4z^2), F = f^')
    def simpson(fn, a, b_, n):
        h = (b_ - a) / n; s = fn(a) + fn(b_)
        for i in range(1, n):
            s += (4 if i % 2 else 2) * fn(a + i * h)
        return s * h / 3
    # F(t) = int f(z) cos(2 pi t z) dz ; integrate on [-Z, Z] + analytic tail bound (|f| <= 1/(pi^2 z^2 (4z^2-1)) )
    Z = 400.0; worst = 0.0
    for t in (0.0, 0.1, 0.37, 0.5, 0.9, 1.0, 1.3, 1.75, 1.99, 2.0, 2.4):
        val = 2 * simpson(lambda z: f_minorant(z) * cos(2 * pi * t * z), 0.0, Z, 400000)
        worst = max(worst, abs(val - Fhat(t)))
    tail = 2 * 1 / (pi ** 2 * 12 * Z ** 3)       # int_Z^inf 1/(4 pi^2 z^4) dz *2
    check('A1 F(t) = (2-|t|+sin(pi|t|)/pi)/4 vs numerical transform', worst < 1e-6 + tail, 'max err %.2e' % worst)
    # convolution derivation: (1/2)1_[-1,1] * ((1+cos pi t)/2) 1_[-1,1]
    worst = 0.0
    for t in [i / 37 for i in range(0, 80)]:
        lo, hi = max(-1.0, t - 1), min(1.0, t + 1)
        v = simpson(lambda u: 0.5 * (1 + cos(pi * (t - u))) / 2, lo, hi, 2000) if hi > lo else 0.0
        worst = max(worst, abs(v - Fhat(t)))
    check('A2 F = (1/2)1_[-1,1] * ((1+cos pi t)/2)1_[-1,1]', worst < 1e-9, 'max err %.2e' % worst)
    check('A3 F(0) = 1/2, F(1) = 1/4, F(2) = 0', abs(Fhat(0) - .5) < 1e-15 and abs(Fhat(1) - .25) < 1e-15 and Fhat(2) == 0)
    ok = all(Fhat(i / 1000) >= 0 for i in range(0, 2001))
    ok2 = all(Fhat(i / 1000 + 1e-4) <= Fhat(i / 1000) + 1e-15 for i in range(0, 2000))
    check('A4 F >= 0 and nonincreasing on [0,2]', ok and ok2)
    worst = max(abs(sum(Fhat(z + j) for j in range(-3, 4)) - 1) for z in [rnd.random() for _ in range(2000)])
    check('A5 sum_j F(z+j) = 1 (Poisson, f(n) = [n=0])', worst < 1e-14, 'max err %.1e' % worst)
    ok = all(f_minorant(z) <= 1e-15 for z in [0.5 + i / 997 for i in range(20000)])
    ok = ok and all(abs(f_minorant(n)) < 1e-15 for n in range(1, 50)) and f_minorant(0) == 1.0
    ok = ok and all(f_minorant(z) <= 1 + 1e-15 for z in [i / 1013 for i in range(3000)])
    check('A6 f <= 0 for |z| >= 1/2, f(n)=0 (n != 0), f <= f(0) = 1', ok)
    # F(2-a) = (a - sin(pi a)/pi)/4 <= pi^2 a^3/24 ; eps_b = sum_{2m<=|h|<2b} F(h/b) < 8/b^3
    ok = all((a - sin(pi * a) / pi) / 4 <= pi ** 2 * a ** 3 / 24 + 1e-18 for a in [i / 1000 for i in range(1, 1001)])
    okb = True
    for b in list(range(3, 400)) + [10 ** 5, 7940197]:
        m = b - 1
        eps = 2 * (Fhat(2 * m / b) + Fhat((2 * m + 1) / b))
        okb = okb and eps < 8 / b ** 3
    check('A7 F(2-a) <= pi^2 a^3/24 and eps_b < 8/b^3', ok and okb)

# ------------------------------------------------------------------------------------------------ B. digit formulas
if 'B' in PARTS:
    print('== B. digit formulas (square AP embedded in Z/b; cube phase F(k)/m)')
    nb = 0; bad = 0; ncarry = 0
    for _ in range(300):
        b = rnd.randrange(30, 6000); m = b - 1; x = rnd.randrange(1, m); n = 60
        if rnd.random() < 0.2:          # force b | x^2 sometimes (the carry case)
            rad = 1; bb_ = b
            for p_ in range(2, b + 1):
                if bb_ % p_ == 0:
                    rad *= p_
                    while bb_ % p_ == 0: bb_ //= p_
            if rad < b: x = rad * rnd.randrange(1, b // rad) if b // rad > 1 else x
        # low end digits by carries (the definition)
        c2, c3 = x * x, x ** 3; k2 = k3 = 0; S = []; C = []
        for j in range(n):
            t = c2 * (j + 1) + k2; S.append(t % b); k2 = t // b
            t = c3 * ((j + 1) * (j + 2) // 2) + k3; C.append(t % b); k3 = t // b
        A, l1, s = low_square(b, x)
        for k in range(n):
            if k == 0:
                bad += S[0] != (x * x) % b
            elif k == 1 and (x * x) % b == 0:
                bad += S[1] != (A + l1 + 1) % b; ncarry += 1
            else:
                l = (l1 + (k - 1) * s) % m
                bad += S[k] != (A + l) % b
            bad += C[k] != cube_digit(b, x ** 3, -k - 1)
            nb += 2
        # high end digits by long division
        HS, HC = high_digits(b, x, n, n)
        A, l1, s = high_square(b, x)
        for j in range(1, n + 1):
            l = (l1 + (j - 1) * s) % m
            bad += HS[j - 1] != (A + l) % b
            bad += HC[j - 1] != cube_digit(b, x ** 3, j - 1)
            nb += 2
    check('B1 (x < m) low square k>=2 (k=1 too unless b | x^2, then +1), k=0, low cube, high square, high cube', bad == 0,
          '%d digits, %d mismatches, %d carry cases' % (nb, bad, ncarry))
    # the embedded value A + l never equals A - 1 (mod b): square digits miss exactly the value A - 1 = A + m
    check('B2 l in [0,m) so y = A + l (mod b) misses A + m', True, 'by construction (l reduced mod m)')

# ------------------------------------------------------------------------------------------------ helpers for C-G
def end_windows(b, x, which, E):
    """Square (A, list of l over 2T-1 consecutive positions) and cube (phase numerators over 2T-1 positions)
    for an end of length E of type which ('J' or 'K'), T = floor((E-5)/2)."""
    m = b - 1; T = (E - 5) // 2; X = x ** 3
    if which == 'J':
        A, l1, s = low_square(b, x)
        ls = [(l1 + (k - 1) * s) % m for k in range(2, 2 * T + 1)]         # positions 2..2T
        ks = [-j - 1 for j in range(0, 2 * T - 1)]                          # cube positions 0..2T-2
    else:
        A, l1, s = high_square(b, x)
        HS, HC = high_digits(b, x, 3, 4)
        z2 = 0
        while HS[z2] == 0: z2 += 1
        z3 = 0
        while HC[z3] == 0: z3 += 1
        ls = [(l1 + (j - 1) * s) % m for j in range(z2 + 1, z2 + 2 * T)]
        ks = [j - 1 for j in range(z3 + 1, z3 + 2 * T)]
    return T, A, s, ls, ks

def median_split(a, bb):
    T = len(a); h = -(-T // 2)
    ia = sorted(range(T), key=lambda i: a[i]); jb = sorted(range(T), key=lambda j: bb[j])
    up_a = ia[T - h:]; lo_b = jb[:h]
    if min(a[i] for i in up_a) >= max(bb[j] for j in lo_b):
        return up_a, lo_b, 0
    lo_a = ia[:h]; up_b = jb[T - h:]
    assert max(a[i] for i in lo_a) < min(bb[j] for j in up_b)
    return lo_a, up_b, 1

def PQ(vals, b, hs):
    n = len(vals)
    return [sum(ef(-h * v, b) for v in vals) / n for h in hs]

def A_T(T, r):
    N = (T - 1) // r
    return sqrt(r) * (T + 2 * sum(T - n * r for n in range(1, N + 1))) / T ** 2

def r_data(m, X, h):
    l = m // gcd(h, m); e0 = gcd(l, X); r = l // e0; p = h // (m // l)
    eta2 = 0 if r % 2 else 1                     # eta = eta2/2
    mod = 2 * e0 * m
    num = (2 * p * X + eta2 * e0 * m) % mod
    theta = min(num, mod - num) / mod
    return l, e0, r, p, eta2, theta

def U_all(m, X, ks, T, hs):
    """U(h) = sum_kappa w_T(kappa) e(h F(k)/m) over the window (centre = middle of ks)."""
    m3 = m ** 3; nums = [cube_phase_num(m, X, k) for k in ks]
    w = [(T - abs(i - (T - 1))) / T ** 2 for i in range(2 * T - 1)]
    return [sum(wi * ef(h * R, m3) for wi, R in zip(w, nums)) for h in hs]

def long_digits(b, E0, maxn):
    m = b - 1; L = -(-b // 5); out = []
    for x in range(1, b):
        if sieve_low(b, x, E0):
            J = J_exact(b, x, L)
            if J >= E0: out.append((x, 'J', J))
        if sieve_high(b, x, E0):
            K = K_exact(b, x, L)
            if K >= E0: out.append((x, 'K', K))
    rnd.shuffle(out)
    return out[:maxn]

# ------------------------------------------------------------------------------------------------ C. median split
if 'C' in PARTS:
    print('== C. median split: fixed sign, exact AP-difference form, mass sum_h F(h/b)|V(h)| <= b/ceil(T/2)')
    worst = 0.0; nc = 0; okall = True; eqcase = 0.0
    cases = []
    for b in (1201, 1601, 2002, 2401, 3001, 3361):
        for (x, which, E) in long_digits(b, -(-(b - 1) // 30), 6):
            cases.append((b, x, which, E))
    for (b, x, which, E) in cases:
        m = b - 1; T, A, s, ls, ks = end_windows(b, x, which, E)
        # positions p = kc + i - j, kc = T-1 (0-based in ls): a_i = l(kc+i), b_j = [j s]_m
        a = [ls[T - 1 + i] for i in range(T)]; bb = [(j * s) % m for j in range(T)]
        if len(set(a)) < T: continue
        I, Jx, eps = median_split(a, bb)
        sign_ok = all((a[i] - bb[j] >= 0) == (eps == 0) for i in I for j in Jx)
        form_ok = all(ls[T - 1 + i - j] == a[i] - bb[j] + eps * m for i in I for j in Jx)
        hs = list(range(0, b)); P = PQ([a[i] for i in I], b, hs); Q = PQ([bb[j] for j in Jx], b, hs)
        mass = 0.0
        for h in range(-2 * b + 1, 2 * b):
            mass += Fhat(h / b) * abs(P[h % b]) * abs(Q[h % b])
        ratio = mass / (b / len(I))
        worst = max(worst, ratio); nc += 1
        okall = okall and sign_ok and form_ok and len(I) == len(Jx) == -(-T // 2)
    check('C1 real ends (end >= m/30, 6 bases): sign, form y_{i-j} = A + a_i - b_j + eps m, |I|=|J|=ceil(T/2)', okall, '%d cases' % nc)
    check('C2 mass <= b/ceil(T/2) on real ends', worst <= 1 + 1e-9, 'max ratio %.10f' % worst)
    # adversarial APs: random l0, s (any gcd), T up to ord; plus s = 1 (equality case)
    worst = 0.0; nc = 0; okall = True
    for it in range(60):
        b = rnd.choice([97, 211, 360, 401, 1000, 1009]); m = b - 1
        s = 1 if it < 6 else rnd.randrange(1, m); g = gcd(s, m); M = m // g
        T = rnd.randrange(4, max(5, min(M, 2 * b // 5)))
        if T > M: continue
        l0 = rnd.randrange(m)
        a = [(l0 + i * s) % m for i in range(T)]; bb = [(j * s) % m for j in range(T)]
        I, Jx, eps = median_split(a, bb)
        okall = okall and all((a[i] - bb[j] >= 0) == (eps == 0) for i in I for j in Jx)
        hs = list(range(b)); P = PQ([a[i] for i in I], b, hs); Q = PQ([bb[j] for j in Jx], b, hs)
        mass = sum(Fhat(h / b) * abs(P[h % b]) * abs(Q[h % b]) for h in range(-2 * b + 1, 2 * b))
        r_ = mass / (b / len(I)); worst = max(worst, r_); nc += 1
        if s == 1: eqcase = max(eqcase, r_)
    check('C3 adversarial APs (60, incl. s = 1): sign and mass <= b/ceil(T/2)', okall and worst <= 1 + 1e-9,
          '%d cases, max ratio %.10f, max ratio at s=1 %.10f' % (nc, worst, eqcase))

# ------------------------------------------------------------------------------------------------ D. subgroup mass
if 'D' in PARTS:
    print('== D. subgroup mass: sum over h != 0, n | h of F|V| <= M(D) = (bk/m) c_g N_k/ceil(T/2) - 1/2, k = dD')
    worst = 0.0; nt = 0; okc = True
    for it in range(400):
        b = rnd.choice([721, 841, 1081, 1261, 1441, 2521, 2311]); m = b - 1
        x = rnd.randrange(2, m); s = (x * x) % m; X = x ** 3
        g = gcd(s, m); d = gcd(X, m); M = m // g
        if M < 10: continue
        T = rnd.randrange(5, min(M, 2 * b // 5))
        l0 = rnd.randrange(m); a = [(l0 + i * s) % m for i in range(T)]; bb = [(j * s) % m for j in range(T)]
        I, Jx, eps = median_split(a, bb)
        Dd = rnd.choice(divisors(m // d)); k = d * Dd; n = m // k
        # check {h: r_h | D} = n Z on [1, 2m)
        for h in range(1, 2 * m):
            okc = okc and ((Dd % r_data(m, X, h)[2] == 0) == (h % n == 0))
        hs = list(range(b)); P = PQ([a[i] for i in I], b, hs); Q = PQ([bb[j] for j in Jx], b, hs)
        sub = sum(Fhat(h / b) * abs(P[h % b]) * abs(Q[h % b]) for h in range(-2 * b + 1, 2 * b) if h != 0 and h % n == 0)
        cg = 3 if g == 1 else 1; Nk = 1 + (T - 1) * g // k
        MD = min((b * k / m) * cg * Nk, b) / len(I) - 0.5
        worst = max(worst, (sub + 0.5) / (MD + 0.5)); nt += 1
    check('D1 r_h | D  <=>  (m/(dD)) | h, every h in [1,2m), 400 random (m, x, D)', okc)
    check('D2 subgroup mass bound', worst <= 1 + 1e-9, '%d tests, max ratio (incl. h=0) %.6f' % (nt, worst))

# ------------------------------------------------------------------------------------------------ E. expansion lemma
if 'E' in PARTS:
    print('== E. e(a C(j,2)/r) = e(eta j/r) sum_t c_t e(t j/r), |c_t| = 1/sqrt(r), eta = 0 (r odd) or 1/2 (r even)')
    worst_rec = 0.0; worst_mag = 0.0; nt = 0
    for r in range(1, 61):
        for a in range(1, r + 1):
            if gcd(a, r) != 1: continue
            eta2 = 0 if r % 2 else 1
            psi = lambda j: Fraction(a * (j * (j - 1) // 2), r)
            c = []
            for t in range(r):
                acc = 0
                for j in range(r):
                    ph = psi(j) - Fraction((2 * t + eta2) * j, 2 * r)
                    acc += cmath.exp(2j * pi * float(ph % 1))
                c.append(acc / r)
            worst_mag = max(worst_mag, max(abs(abs(ct) - 1 / sqrt(r)) for ct in c))
            for j in range(-2 * r, 3 * r):
                lhs = cmath.exp(2j * pi * float(psi(j) % 1))
                rhs = sum(ct * cmath.exp(2j * pi * float(Fraction((2 * t + eta2) * j, 2 * r) % 1)) for t, ct in enumerate(c))
                worst_rec = max(worst_rec, abs(lhs - rhs))
            nt += 1
    check('E1 expansion reconstructs e(psi(j)), r <= 60, all a coprime', worst_rec < 1e-10, '%d (a,r), max err %.1e' % (nt, worst_rec))
    check('E2 |c_t| = 1/sqrt(r)', worst_mag < 1e-12, 'max err %.1e' % worst_mag)
    # cosecant identity and A_T <= B_T
    worst = 0.0
    for _ in range(3000):
        r = rnd.randrange(1, 200); z = rnd.random()
        if abs(sin(pi * r * z)) < 1e-3: continue
        lhs = sum(1 / sin(pi * (z + t / r)) ** 2 for t in range(r)); rhs = r * r / sin(pi * r * z) ** 2
        worst = max(worst, abs(lhs / rhs - 1))
    check('E3 sum_t csc^2(pi(z+t/r)) = r^2 csc^2(pi r z)', worst < 1e-8, 'max rel err %.1e' % worst)
    ok = True; worst = 0.0
    for T in list(range(2, 80)) + [1000, 297934]:
        for r in list(range(1, min(T * 3, 400))) + [T, T + 1, 2 * T + 7]:
            at = A_T(T, r); bt = Bfun(T, r)
            ok = ok and at <= bt * (1 + 1e-12)
            if r >= T: ok = ok and abs(at - sqrt(r) / T) < 1e-12
    check('E4 A_T(r) <= (1 + r^2/4T^2)/sqrt(r), A_T(r) = sqrt(r)/T for r >= T', ok)

# ------------------------------------------------------------------------------------------------ F. U(h) bounds
if 'F' in PARTS:
    print('== F. |U(h)| <= A_T(r_h) and <= r^{3/2}/(T^2 sin^2(pi theta)) on real digits, every h in [1,2m)')
    okA = okC = True; ratioA = ratioC = 0.0; nt = 0
    for (b, x, which, E) in [(b, x, w, E) for b in (601, 721, 841, 1009, 1261) for (x, w, E) in long_digits(b, -(-(b - 1) // 30), 3)]:
        m = b - 1; X = x ** 3; T, A, s, ls, ks = end_windows(b, x, which, E)
        hs = list(range(1, 2 * m)); U = U_all(m, X, ks, T, hs)
        for h, u in zip(hs, U):
            l, e0, r, p, eta2, theta = r_data(m, X, h)
            at = A_T(T, r); ratioA = max(ratioA, abs(u) / at)
            if theta > 0:
                cb = r ** 1.5 / (T * T * sin(pi * theta) ** 2); ratioC = max(ratioC, abs(u) / cb)
            nt += 1
    check('F1 |U(h)| <= A_T(r_h)', ratioA <= 1 + 1e-9, '%d (digit,h) pairs, max ratio %.6f' % (nt, ratioA))
    check('F2 |U(h)| <= cosecant bound', ratioC <= 1 + 1e-9, 'max ratio %.6f' % ratioC)
    # random digits (not only long ends) and small T
    ratioA = ratioC = 0.0; nt = 0
    for _ in range(25):
        b = rnd.choice([241, 361, 433, 541, 577, 721]); m = b - 1; x = rnd.randrange(1, m); X = x ** 3
        T = rnd.randrange(3, 60); ks = list(range(rnd.randrange(-500, 500), 0))[:2 * T - 1]
        if len(ks) < 2 * T - 1: continue
        U = U_all(m, X, ks, T, range(1, 2 * m))
        for h, u in zip(range(1, 2 * m), U):
            l, e0, r, p, eta2, theta = r_data(m, X, h)
            ratioA = max(ratioA, abs(u) / A_T(T, r))
            if theta > 0: ratioC = max(ratioC, abs(u) / (r ** 1.5 / (T * T * sin(pi * theta) ** 2)))
            nt += 1
    check('F3 same on random digits and windows', ratioA <= 1 + 1e-9 and ratioC <= 1 + 1e-9,
          '%d pairs, max ratios %.6f, %.6f' % (nt, ratioA, ratioC))

# ------------------------------------------------------------------------------------------------ G. certificate
if 'G' in PARTS:
    print('== G. certificate on real collision-free ends: (1/b) sum_h F e(-h/2b) V U <= 0 and max_{1<=h<2m}|U| >= delta_T')
    okI = okD = True; nt = 0; minratio = 1e9; minS = 1e9; ninv = 0; okINV = True
    for b in (601, 841, 1201, 1601, 2002):
        m = b - 1
        for (x, which, E) in long_digits(b, -(-m // 40), 5):
            T, A, s, ls, ks = end_windows(b, x, which, E)
            if T < 4: continue
            X = x ** 3
            a = [ls[T - 1 + i] for i in range(T)]; bb = [(j * s) % m for j in range(T)]
            I, Jx, eps = median_split(a, bb)
            # V(h) exactly from the digits: y_p = (A + l_p) mod b, law of p = (T-1) + i - j
            law = {}
            for i in I:
                for j in Jx:
                    p_ = T - 1 + i - j; law[p_] = law.get(p_, 0) + 1
            tot = len(I) * len(Jx)
            ydig = {p_: (A + ls[p_]) % b for p_ in law}
            hs = list(range(-2 * b + 1, 2 * b))
            U = U_all(m, X, ks, T, [h for h in hs])
            Vd = {}
            for h in range(b):
                Vd[h] = sum(c * ef(-h * ydig[p_], b) for p_, c in law.items()) / tot
            full = sum(Fhat(h / b) * ef(-h, 2 * b) * Vd[h % b] * u for h, u in zip(hs, U))
            okI = okI and full.real <= 1e-9 and abs(full.imag) < 1e-9
            S = sum(Fhat(h / b) * abs(Vd[h % b]) * abs(u) for h, u in zip(hs, U) if h != 0 and abs(h) < 2 * m)
            eps_b = 2 * (Fhat(2 * m / b) + Fhat((2 * m + 1) / b))
            minS = min(minS, S / (0.5 - eps_b))
            dT = (0.5 - eps_b) / (b / -(-T // 2) - 0.5)
            mx = max(abs(u) for h, u in zip(hs, U) if 1 <= h < 2 * m)
            minratio = min(minratio, mx / dT); nt += 1
            okD = okD and mx >= dT
            # the inversion chain of section 5 at this (small) m, for every h with |U(h)| >= delta_T
            for h, uu in zip(hs, U):
                if 1 <= h < 2 * m and abs(uu) >= dT:
                    l, e0, r, p, eta2, theta = r_data(m, X, h)
                    okInv = A_T(T, r) >= dT
                    ur = r ** 0.75 / (T * sqrt(dT))
                    if ur < 1:
                        okInv = okInv and e0 * m * theta <= e0 * r ** 0.75 * (m / T) / (pi * sqrt(dT) * sqrt(1 - ur * ur)) * (1 + 1e-12)
                    ninv += 1; okINV = okINV and okInv
    check('G1 periodised minorant identity: sum_h F(h/b) e(-h/2b) V(h) U(h) <= 0', okI, '%d real ends' % nt)
    check('G2 sum_{0<|h|<2m} F|V||U| >= 1/2 - eps_b', minS >= 1 - 1e-9, 'min ratio %.4f' % minS)
    check('G3 max_{1<=h<2m} |U(h)| >= delta_T', okD, 'min ratio max|U|/delta_T = %.3f' % minratio)
    check('G4 every h with |U(h)| >= delta_T: A_T(r_h) >= delta_T and |tau\'| <= e0 r^(3/4) (m/T)/(pi sqrt(delta_T) sqrt(1-u^2))',
          okINV, '%d frequencies' % ninv)

# ------------------------------------------------------------------------------------------------ H. constants
def dbound(g):
    out = g; gg = g
    for p in range(2, g + 1):
        e = 0
        while gg % p == 0: gg //= p; e += 1
        out *= p ** (e // 2)
    return out

if 'H' in PARTS:
    print('== H. constants: B1(alpha) (least m with sqrt(m)(4b - t) < t^2(1 - 16/b^3), t = (alpha m - 6)/2), R, H')
    print('   alpha      B1        [(2/a)(8/a-1)]^2   R      H       delta      u_max   gmax dmax')
    ok = True
    for al in (Fraction(1, 8), Fraction(1, 10), Fraction(3, 40), Fraction(1, 14), Fraction(1, 20), Fraction(1, 30)):
        a = float(al); B, R, H, u, dl = constants(a)
        # monotonicity spot check: condition holds at B, fails at B-1, holds on a grid above B
        ok = ok and Phi_ok(a, B) and not Phi_ok(a, B - 1) and all(Phi_ok(a, B + k * 997) for k in range(0, 2000))
        # B_t(R) < delta, B_t(R-1) >= delta ; t > R ; u < 1
        t = tlow(a, B)
        ok = ok and Bfun(t, R) < dl and Bfun(t, R - 1) >= dl and t > R and u < 1
        # exact T vs t on a range of m: T = floor((ceil(a m) - 5)/2) >= t
        for mm in range(B, B + 3000):
            E = -(-al.numerator * mm // al.denominator); T = (E - 5) // 2
            ok = ok and T >= tlow(a, mm)
        gmax = int(B / (a * B - 7))
        dmax = max(dbound(gg) for gg in range(1, gmax + 1))
        print('   %-8s %-9d %-18.0f %-6d %-7.2f %.6f %.4f  %d    %d' % (str(al), B, ((2 / a) * (8 / a - 1)) ** 2, R, H, dl, u, gmax, dmax))
    check('H1 B1 is the threshold (holds at B1 and on a grid above, fails at B1-1); R, u; T >= t', ok)
    # d <= g * prod p^floor(v_p(g)/2) : exhaustive over x mod m for m <= 3000
    ok = True
    for m in range(2, 1500):
        for x in range(1, m):
            g = gcd(x * x, m); d = gcd(x ** 3, m)
            bound = g; gg = g
            for p in range(2, g + 1):
                e = 0
                while gg % p == 0: gg //= p; e += 1
                bound *= p ** (e // 2)
            ok = ok and bound % d == 0
    check('H2 d | g * prod p^floor(v_p(g)/2), every x, m < 1500', ok)
    # g = d for m/g prime with m/g > g
    ok = True
    for m in range(6, 3000):
        for x in range(1, m):
            g = gcd(x * x, m); P_ = m // g
            if P_ > g and all(P_ % q for q in range(2, isqrt(P_) + 1)) and P_ > 1:
                ok = ok and gcd(x ** 3, m) == g
    check('H3 m/g prime > g  =>  d = g (every x, m < 3000)', ok)
    ok = True; rows = []
    for al in (1/8, 1/10, 3/40, 1/14, 1/20, 1/30):
        B = B1(al); G = int(B / (al * B - 7)); D = max(dbound(gg) for gg in range(1, G + 1))
        ok = ok and B > 8 * D * D and G * G < B and D <= G ** 1.5; rows.append((round(al, 4), G, D))
    check('H4 G(alpha), D(alpha) = max d; B1 > 8 D^2 and G^2 < B1 for every tabled alpha', ok, str(rows))

# ------------------------------------------------------------------------------------------------ I. prime m refinement
if 'I' in PARTS:
    print('== I. prime m: |U(m)| >= 2(1/2 - eps - rho M)/(1+2/b) + rho, rho = sqrt(m)/t, M = 2b/t - 1/2')
    for al in (3 / 40, 1 / 10):
        def lowU(mm):
            b = mm + 1; t = tlow(al, mm); rho = sqrt(mm) / t; Mt = 2 * b / t - 0.5
            return 2 * (0.5 - 8 / b ** 3 - rho * Mt) / (1 + 2 / b) + rho
        def ok13(mm):
            t = tlow(al, mm); T_ = t
            return lowU(mm) > 1 / (T_ * T_ * sin(pi / (2 * T_)) ** 2)
        lo, hi = B1(al), B1(al)
        while not ok13(hi): hi *= 2
        while hi - lo > 1:
            mid = (lo + hi) // 2
            if ok13(mid): hi = mid
            else: lo = mid
        mono = all(ok13(hi + k * 10007) for k in range(3000))
        Y = hi / tlow(al, hi)
        print('   alpha = %.4f: for prime m >= %d (%.2f B1), |U(m)| > 1/(T^2 sin^2(pi/2T)), so ||X/m|| < 1/(2T), |tau| < %.2f'
              % (al, hi, hi / B1(al), Y / 2))
        check('I1 alpha=%.4f threshold monotone on grid' % al, mono)
    # D_T(z) <= 1/(T^2 sin^2(pi/2T)) when ||z|| >= 1/(2T)
    ok = True
    for T in (5, 17, 100, 1000):
        for z in [1 / (2 * T) + i / (7919 * T) for i in range(4000)]:
            DT = (sin(pi * T * z) / (T * sin(pi * z))) ** 2 if sin(pi * z) else 1
            ok = ok and DT <= 1 / (T * T * sin(pi / (2 * T)) ** 2) + 1e-12
    check('I2 Fejer: ||z|| >= 1/2T  =>  D_T(z) <= 1/(T^2 sin^2(pi/2T))', ok)

# ------------------------------------------------------------------------------------------------ J. composite m
def cover(m, g, d, al, r0, gamma, groups='smooth'):
    """Left side of the cover criterion with S = {r | m/d : r < r0}; returns (lhs, rhs) or None if gamma < sqrt(m/d)/T."""
    b = m + 1; t = tlow(al, m); T = t; half = T / 2
    if gamma < sqrt(m // d) / T: return None
    Mtot = 2 * b / T - 0.5
    divs = divisors(m // d)
    bad = [r for r in divs if r >= r0 and A_T_real(T, r) > gamma]
    def MD(D):
        k = d * D; cg = 3 if g == 1 else 1; Nk = 1 + (T - 1) * g / k
        return min((b * k / m) * cg * Nk, b) / half - 0.5
    lhs = gamma * Mtot
    if groups == 'single':
        for r in bad: lhs += (A_T_real(T, r) - gamma) * MD(r)
    else:   # one group for the 100-smooth part, singletons for the rest
        u = 1; q = m // d
        for p in range(2, 101):
            while q % p == 0: q //= p; u *= p
        sm = [r for r in bad if u % r == 0]; rest = [r for r in bad if u % r]
        if sm: lhs += (max(A_T_real(T, r) for r in sm) - gamma) * MD(u)
        for r in rest: lhs += (A_T_real(T, r) - gamma) * MD(r)
    return lhs, 0.5 - 8 / b ** 3

def A_T_real(T, r):
    # B_T bound (valid for real T, any r); exact A_T needs integer T
    return min(Bfun(T, r), sqrt(r) / T) if r >= T else Bfun(T, r)

def best_cutoff(m, g, d, al):
    """Least retained cutoff r0 (S = divisors of m/d below r0) for which the cover criterion holds for some gamma on a
    grid gamma = sqrt(m/d)/t * 1.04^k; grouping: the 100-smooth part of m/d as one group, other divisors singletons."""
    b = m + 1; T = tlow(al, m); half = T / 2; Mtot = 2 * b / T - 0.5; rhs = 0.5 - 8 / b ** 3
    q = m // d; divs = divisors(q); u = 1
    for p in range(2, 101):
        while q % p == 0: q //= p; u *= p
    Av = {r: A_T_real(T, r) for r in divs}
    def MD(D):
        k = d * D; cg = 3 if g == 1 else 1; Nk = 1 + (T - 1) * g / k
        return min((b * k / m) * cg * Nk, b) / half - 0.5
    MDu = MD(u); MDr = {r: MD(r) for r in divs}
    gmin = sqrt(m // d) / T; best = None
    cand = sorted(divs + [10 ** 12])
    for kk in range(0, 80):
        gamma = gmin * 1.04 ** kk
        if gamma * Mtot >= rhs: break
        lo_ok = None
        for r0 in reversed(cand):
            bad = [r for r in divs if r >= r0 and Av[r] > gamma]
            sm = [r for r in bad if u % r == 0]; rest = [r for r in bad if u % r]
            lhs = gamma * Mtot + ((max(Av[r] for r in sm) - gamma) * MDu if sm else 0.0)
            lhs += sum((Av[r] - gamma) * MDr[r] for r in rest)
            if lhs < rhs: lo_ok = r0
            else: break
        if lo_ok is not None and (best is None or lo_ok < best[0]):
            best = (lo_ok, gamma)
    return best

if 'J' in PARTS:
    print('== J. composite m: divisor-cover criterion')
    al = 3 / 40
    m = 2 * 2520 * 5003
    for (g, d) in ((2, 2), (1, 1)):
        for r0 in (225, 500):
            for gamma in (max(0.00376, 1.01 * sqrt(m // d) / tlow(al, m)),):
                res = cover(m, g, d, al, r0, gamma, 'single')
                res2 = cover(m, g, d, al, r0, gamma, 'smooth')
                print('   m = 2*2520*5003, (g,d) = (%d,%d), cutoff %d, gamma %.5f: lhs single-groups %.4f, smooth-group %.4f, rhs %.4f'
                      % (g, d, r0, gamma, res[0], res2[0], res[1]))
        bc = best_cutoff(m, g, d, al)
        print('   best cutoff found (smooth grouping, gamma grid): %s' % (bc,))
    print('   note: (g,d) = (2,2) is not realisable for this m (v_2(m) = 4 forces v_2(g) in {0,2,4}); (1,1) is.')
    check('J1 advisor example (g=d=2, gamma = 0.00376): cutoff 500 holds with the 5003j denominators included',
          cover(m, 2, 2, al, 500, 0.00376, 'smooth')[0] < 0.5 - 8 / (m + 1) ** 3)
    # survey: windows of 150 consecutive m at B1, 4 B1, 16 B1; g = d = 1 (units)
    B = B1(al); _, R, H, u, dl = constants(al)
    import collections
    nst = 0
    for mult in (1, 4, 16):
        rows = []
        for mm in range(mult * B, mult * B + 150):
            divs = divisors(mm)
            plain = [r for r in divs if r < R]
            bc = best_cutoff(mm, 1, 1, al)
            S = [r for r in divs if bc and r < bc[0]] if bc else plain
            gam = bc[1] if bc else dl
            Hg = (mm / tlow(al, mm)) / (pi * sqrt(gam))
            size = lambda SS: sum(sum(1 for p in range(1, 2 * r) if gcd(p, r) == 1) *
                                  (2 * int(Hg * r ** 0.75 * (2 if r % 2 == 0 else 1)) + 1) for r in SS)
            rows.append((mm, max(plain), max(S), size(S), size(plain)))
            nst += 1
        n1 = sum(1 for z in rows if z[2] == 1); n100 = sum(1 for z in rows if z[2] <= 100)
        imp = sum(1 for z in rows if z[2] < z[1])
        vac = sum(1 for z in rows if z[3] >= z[0])
        med = sorted(z[3] for z in rows)[len(rows) // 2]
        print('   m in [%d B1, +150): retained set improved by the cover criterion in %d; max retained r = 1 in %d, <= 100 in %d; '
              'list size (triples) >= m in %d; median size %d (plain lemma median %d)'
              % (mult, imp, n1, n100, vac, med, sorted(z[4] for z in rows)[len(rows) // 2]))
    check('J2 survey ran', nst == 450)

# ------------------------------------------------------------------------------------------------ K. enumeration
if 'K' in PARTS:
    print('== K. enumeration (enum.py output): every digit with an end >= alpha m, alpha = 3/40, 1/10; class membership')
    fn = os.path.join(os.path.dirname(os.path.abspath(__file__)), 'enum_101_30001.out')
    E = []; done = set(); surv = 0
    with open(fn) as fh:
        for line in fh:
            p_ = line.split()
            if p_[0] == 'E': E.append((int(p_[1]), int(p_[2]), p_[3], int(p_[4])))
            elif p_[0] == 'B': done.add(int(p_[1])); surv += int(p_[2]) + int(p_[3])
    lastb = max(done); complete = done == set(range(101, lastb + 1))
    check('K1 enumeration covers every base 101..%d' % lastb, complete, '%d long ends (>= ceil(3m/40)), %d sieve survivors' % (len(E), surv))
    # consistency: recompute every digit's exact J, K (no sieve) in sample bases
    okc = True; nchk = 0
    for b in [101, 102, 257, 500, 1000, 1729, 2401, 3000, 4097, 5001] + rnd.sample(range(5002, min(lastb, 12000) + 1), 4):
        if b > lastb: continue
        m = b - 1; L = -(-b // 5); E0 = -(-3 * m // 40)
        ref = set()
        for x in range(1, b):
            J = J_exact(b, x, L); K = K_exact(b, x, L)
            if J >= E0: ref.add((b, x, 'J', J))
            if K >= E0: ref.add((b, x, 'K', K))
        got = set(e for e in E if e[0] == b)
        okc = okc and ref == got; nchk += 1
    check('K2 sieve + exact = exact on every digit of %d sample bases' % nchk, okc)
    # the first chunks ran a sieve that also used low square position 1, whose closed form is off by one when b | x^2:
    # recompute J exactly for every such digit in every base (and K for all of them, for good measure)
    okc = True; ncar = 0; Eset = set(E)
    for b in range(101, lastb + 1):
        m = b - 1; L = -(-b // 5); E0 = -(-3 * m // 40)
        rad = 1; q = b; p = 2
        while p * p <= q:
            if q % p == 0:
                rad *= p
                while q % p == 0: q //= p
            p += 1
        rad *= q
        if rad == b: continue
        for x in range(rad, b, rad):
            if x == m: continue
            ncar += 1
            J = J_exact(b, x, L)
            okc = okc and ((J >= E0) == ((b, x, 'J', J) in Eset))
    check('K3 every digit with b | x^2 (%d digits): exact J agrees with the enumeration' % ncar, okc)
    def isprime(n):
        return n > 1 and all(n % q for q in range(2, isqrt(n) + 1))
    def r1_height(m, x):
        """min |tau''| over e0 | d, 1 <= p < 2 e0, gcd(p, e0) = 1, p (x^3/e0) = tau'' (mod m): the r = 1 list's height."""
        X = x ** 3; d = gcd(X, m); best = None
        for e0 in divisors(d):
            for p in range(1, 2 * e0):
                if gcd(p, e0) != 1: continue
                tt = abs(centered(p * (X // e0), m))
                if best is None or tt < best[0]: best = (tt, e0, p)
        return best
    import collections
    for alname, al in (('3/40', Fraction(3, 40)), ('1/10', Fraction(1, 10))):
        a = float(al); _, R, H, u, dl = constants(a)
        rows = [(b - 1, x, w, end) for (b, x, w, end) in E if end * al.denominator >= al.numerator * (b - 1)]
        nfull = sum(1 for (m_, x, w, end) in rows if class_witness(m_, x, R, H) is not None) if alname == '1/10' or True else 0
        print('   alpha = %s (R = %d, H = %.2f): %d long ends; all in C(alpha) (Theorem C list with these R, H): %s'
              % (alname, R, H, len(rows), nfull == len(rows)))
        last_out = None; last_out_mgp = None
        for lo, hi in ((100, 1000), (1000, 3000), (3000, 10000), (10000, 30001)):
            sub = [z for z in rows if lo <= z[0] < hi]
            if not sub:
                continue
            hts = [(r1_height(m_, x), m_, x, w, end) for (m_, x, w, end) in sub]
            mx = max(hts, key=lambda z: z[0][0])
            nbases = len(set(z[0] for z in sub)); npr = sum(1 for z in sub if isprime(z[0]))
            me = max(sub, key=lambda z: z[3] / z[0])
            print('   alpha = %s, m in [%d, %d): %d long ends in %d bases (%d with m prime); max end/m %.4f (m=%d x=%d %s); '
                  'max r=1 height %d (m=%d x=%d, e0=%d p=%d)'
                  % (alname, lo, hi, len(sub), nbases, npr, me[3] / me[0], me[0], me[1], me[2], mx[0][0], mx[1], mx[2], mx[0][1], mx[0][2]))
            for (ht, m_, x, w, end) in hts:
                if ht[0] > H:
                    last_out = max(last_out or 0, m_)
                    if isprime(m_ // gcd(x * x, m_)): last_out_mgp = max(last_out_mgp or 0, m_)
            if lo >= 3000:
                cl = collections.Counter()
                for (ht, m_, x, w, end) in hts:
                    cl[(gcd(x * x, m_), ht[2], ht[1] * (1 if centered(ht[2] * (x ** 3 // ht[1]), m_) >= 0 else -1) * ht[0])] += 1
                print('      classes (g, q, tau = e0 tau\'\') of the long digits, by count: %s' % cl.most_common(40))
        print('   alpha = %s: last m with a long digit outside the r = 1 list (height > H = %.1f): %s; among digits with m/g prime: %s'
              % (alname, H, last_out, last_out_mgp))

print('FAILS:', FAILS)
sys.exit(1 if FAILS else 0)
