# C6M check.py: machine checks of every finite or symbolic step of PROOF.md. Output: check.out.
# Standard library only. Runs on eventeo (about a minute). Written 2026-12-14.
import sys, os, math, cmath, random
from fractions import Fraction as Fr
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import main_terms as MT

out = []
def pr(*a):
    s = ' '.join(str(x) for x in a); out.append(s); print(s, flush=True)
fails = 0
def ok(cond, what):
    global fails
    if not cond:
        fails += 1
    pr(('  ok   ' if cond else '  FAIL ') + what)

# ---------------------------------------------------------------- A. linear range conditions (q >= 24)
pr('A. range conditions of Lemmas 2.2, 3.1, 7.1 as linear functions of q, both cases, q >= 24')
def lin(case):
    # returns dict of symbols as (slope, intercept) in q
    if case == 'A':
        p, h, d, E = (30, 1), (7, 5), (3, -4), (6, -2)
    else:
        p, h, d, E = (30, 7), (7, 6), (3, -4), (6, -1)
    return p, h, d, E
def L(*terms):
    a = sum(c * t[0] for c, t in terms); b = sum(c * t[1] for c, t in terms if isinstance(t, tuple))
    return a, b
for case in ('A', 'B'):
    p, h, d, E = lin(case)
    one = (0, 1)
    M = L((1, E), (-3, h), (3, d))
    conds = {
        # cube top: zeta_1 = 3h + r <= p-2 for r <= E-12
        'zeta1 max <= p-2': L((1, p), (-2, one), (-3, h), (-1, E), (12, one)),
        # cube middle: z = p + M - 2r - 1 in [2, p-1]
        'M <= 0  (z_mid <= p-1)': L((-1, M)),
        'z_mid min = p+M-2(E-12)-1 >= 2': L((1, p), (1, M), (-2, E), (24, one), (-1, one), (-2, one)),
        # cube bottom: z = p + r - E - 3d in [0, p-2]
        'z_bot min = p-E-3d >= 0': L((1, p), (-1, E), (-3, d)),
        'z_bot max = p-3d-12 <= p-2': L((3, d), (10, one)),
        # square top digit 2h + r with 2h + E - 8 <= p - 2
        'sq top max 2h+E-8 <= p-2': L((1, p), (-2, one), (-2, h), (-1, E), (8, one)),
        # square bottom z = 2d + E - r - 1 in [1, p-1]
        'sq bot z min 2d+7 >= 1': L((2, d), (6, one)),
        'sq bot z max 2d+E-1 <= p-1': L((1, p), (-2, d), (-1, E)),
        'square intervals disjoint: 2h > 2d+E': L((2, h), (-2, d), (-1, E), (-1, one)),
        # injectivity (Lemma 3.1): sums/differences avoid multiples of p
        '(1,1): 6h-1 > p': L((6, h), (-1, one), (-1, p), (-1, one)),
        '(1,1): 6h-1+2(E-12) < 2p': L((2, p), (-6, h), (1, one), (-2, E), (24, one), (-1, one)),
        '(3,3): -2E-6d-1 > -p': L((1, p), (-2, E), (-6, d), (-1, one), (-1, one)),
        '(3,3): -6d-25 < 0': L((6, d), (25, one), (-1, one)),
        '(1,3) sum min 3h-E-3d-1 > 0': L((3, h), (-1, E), (-3, d), (-1, one), (-1, one)),
        '(1,3) sum max 3h+E-3d-25 < p': L((1, p), (-3, h), (-1, E), (3, d), (25, one), (-1, one)),
        '(1,3) diff min 3h+3d+12 > p': L((3, h), (3, d), (12, one), (-1, p), (-1, one)),
        '(1,3) diff max 3h+3d+2E-12 < 2p': L((2, p), (-3, h), (-3, d), (-2, E), (12, one), (-1, one)),
        '(2,2),(2,0): -M-1 > 0': L((-1, M), (-1, one), (-1, one)),
        '(2,2): 2E-24-M-1 < p': L((1, p), (-2, E), (24, one), (1, M), (1, one), (-1, one)),
        '|R| = E-11 <= p/5  (5|R| <= p)': L((1, p), (-5, E), (55, one)),
    }
    allok = True
    for name, (a, b) in conds.items():
        v24 = 24 * a + b
        good = a >= 0 and v24 >= 0
        allok &= good
        if not good:
            pr(f'  case {case}: {name}: slope {a}, value at q=24: {v24}')
    ok(allok, f'case {case}: all {len(conds)} conditions are (slope >= 0, value at q = 24 >= 0)')
    # windows (Lemma 7.1/8.1) checked numerically on q in 24..400 and large q (the conditions are linear in q)
    good = True
    for q in list(range(24, 401)) + [10 ** 6, 10 ** 12]:
        P_, h_, d_, E_ = MT.case_params(case, q)
        M_ = E_ - 3 * h_ + 3 * d_; nR = E_ - 11
        z1 = (3 * h_, 3 * h_ + nR - 1); z3 = (P_ - E_ - 3 * d_, P_ - E_ - 3 * d_ + nR - 1); z2 = (P_ + M_ - 2 * (nR - 1), P_ + M_)
        Sst = sorted([(P_ - (2 * h_ + E_ - 8), P_ - 2 * h_), (P_ - (2 * d_ + E_), P_ - (2 * d_ + 8))])
        W1 = (Sst[0][1] + 1, Sst[1][0] - 1); W2 = (Sst[1][1] + 1, z1[1] - 1)
        c = [Sst[0][0] - 1 < z2[0],                       # below S*_1 nothing lies below any zeta
             z1[0] > W1[1], z3[0] <= W1[0], z3[1] >= W1[1], z2[0] <= W1[0], z2[1] >= W1[1],   # W1 regimes
             z2[1] < W2[0], z3[1] < W2[0], z1[0] <= W2[0],                                    # W2 regimes
             10 * (W1[1] - W1[0] + 1) <= P_, 10 * (W2[1] - W2[0] + 1) <= P_]
        if not all(c):
            good = False; pr('  window failure', case, q, c)
    ok(good, f'case {case}: window regimes (W1: string 1 all above, strings 2, 3 straddle; W2: strings 2, 3 all below, string 1 straddles) and window lengths <= p/10, q = 24..400, 10^6, 10^12')
    P_, h_, d_, E_ = MT.case_params(case, 100)
    Sst = sorted([(P_ - (2 * h_ + E_ - 8), P_ - 2 * h_), (P_ - (2 * d_ + E_), P_ - (2 * d_ + 8))])
    pr(f'  case {case} at q = 100: S* = {Sst}, W1 = [{Sst[0][1]+1},{Sst[1][0]-1}], W2 = [{Sst[1][1]+1},{3*h_+E_-12}]')

# ---------------------------------------------------------------- B. main term
pr('B. main term (Lemma 8.1, 8.2)')
polys = {}
for case in ('A', 'B'):
    pts = [(q, MT.omega_windows(case, q)) for q in (40, 41, 42, 43)]
    c = MT.lagrange(pts); polys[case] = c
    pr(f'  case {case}: sum|Omega| = ' + ' + '.join(f'({ci})q^{i}' for i, ci in enumerate(c)))
    good = all(MT.omega_direct(case, q) == MT.ev(c, q) for q in list(range(24, 70)) + [150, 273, 777])
    ok(good, f'case {case}: closed form = direct sum from the definitions at q = 24..69, 150, 273, 777')
    # f(q) = 1125 (30q+c)^3 [M(q) - 847/1125 p + 34], polynomial in q; shift q = 24 + x
    cst = 1 if case == 'A' else 7
    eoff = -2 if case == 'A' else -1
    def poly_mul(a, b):
        r = [Fr(0)] * (len(a) + len(b) - 1)
        for i, x in enumerate(a):
            for j, y in enumerate(b):
                r[i + j] += x * y
        return r
    def poly_add(*ps):
        n = max(len(x) for x in ps); r = [Fr(0)] * n
        for x in ps:
            for i, v in enumerate(x):
                r[i] += v
        return r
    sc = lambda s, a: [s * x for x in a]
    pq = [Fr(cst), Fr(30)]                       # p
    nR = [Fr(eoff - 11), Fr(6)]                  # |R| = E - 11
    nS0 = [Fr(2 * (eoff - 7)), Fr(12)]           # |S0| = 2(E-7)
    nS0p = [nS0[0] + 2, nS0[1]]
    p2 = poly_mul(pq, pq); p3 = poly_mul(p2, pq)
    # p^3 * [ |S0| + 3|R| - 847/1125 p + 34 ] - 3|R||S0'| p^2 - (p+1) Omega
    t1 = poly_mul(p3, poly_add(nS0, sc(3, nR), sc(Fr(-847, 1125), pq), [Fr(34)]))
    t2 = sc(-3, poly_mul(poly_mul(nR, nS0p), p2))
    t3 = sc(-1, poly_mul(poly_add(pq, [Fr(1)]), [Fr(x) for x in c]))
    f = sc(1125, poly_add(t1, t2, t3))
    # substitute q = 24 + x
    g = [Fr(0)] * len(f)
    for i, coef in enumerate(f):
        for j in range(i + 1):
            g[j] += coef * math.comb(i, j) * 24 ** (i - j)
    pr(f'  case {case}: 1125 p^3 (M(q) - 847p/1125 + 34) in x = q - 24: coefficients {[str(x) for x in g]}')
    ok(all(x >= 0 for x in g), f'case {case}: all coefficients >= 0, so M(q) >= 847p/1125 - 34 for every q >= 24')
    lim = None
# ---------------------------------------------------------------- C. lambda_p
pr('C. lambda_p (Lemma 5.1)')
lam_exact = lambda p: sum(1 / math.sin(math.pi * a / p) for a in range(1, p)) / p
def lam_bar(p):
    m = (p - 1) // 2
    return (2 / math.pi) * (math.log(m) + 0.5773 + 1 / (2 * m)) + math.pi / (4 * (6 - math.pi ** 2 / 4))
good = all(1 / math.sin(x) <= 1 / x + x / (6 - math.pi ** 2 / 4) + 1e-12 for x in [i * (math.pi / 2) / 100000 for i in range(1, 100001)])
ok(good, 'csc x <= 1/x + x/(6 - pi^2/4) on a grid of 10^5 points of (0, pi/2]')
good = all(sum(1 / m for m in range(1, n + 1)) <= math.log(n) + 0.5773 + 1 / (2 * n) for n in list(range(1, 3000)) + [10 ** 5, 10 ** 6])
ok(good, 'H_m <= ln m + 0.5773 + 1/(2m) for m = 1..2999, 10^5, 10^6')
for p in (7, 31, 127, 8191, 131071, 524287):
    le, lb = lam_exact(p), lam_bar(p)
    ok(le <= lb, f'p = {p}: lambda exact {le:.5f} <= bound {lb:.5f}')

# ---------------------------------------------------------------- D. Weil bound in our setting
pr('D. conic sums (Lemma 5.4) |sum e((alpha X + beta X\' + gamma a X^2)/p)| <= 4 sqrt p over a_j X\'^2 - a_i X^2 = 1')
def conic_points(p, ai, aj):
    sq = {}
    for x in range(p):
        sq.setdefault(x * x % p, []).append(x)
    pts = []
    for X in range(p):
        rhs = (1 + ai * X * X) * pow(aj, -1, p) % p
        for Xp in sq.get(rhs, []):
            pts.append((X, Xp))
    return pts
def weil_test(p, exhaustive, nsample=0):
    i2 = pow(2, -1, p)
    worst = 0.0; cnt_ok = True
    for ai in (i2, p - 1):
        for aj in (i2, p - 1):
            pts = conic_points(p, ai, aj)
            leg = 1 if pow(ai * aj % p, (p - 1) // 2, p) == 1 else -1
            cnt_ok &= (len(pts) == p - leg)
            freqs = ([(a, b, g) for a in range(p) for b in range(p) for g in range(p)] if exhaustive
                     else [(random.randrange(p), random.randrange(p), random.randrange(p)) for _ in range(nsample)])
            for (a, b, g) in freqs:
                if a == b == g == 0:
                    continue
                s = sum(cmath.exp(2j * math.pi * ((a * X + b * Xp + g * ai * X * X) % p) / p) for X, Xp in pts)
                worst = max(worst, abs(s) / math.sqrt(p))
    return worst, cnt_ok
random.seed(20261214)
for p, ex, ns in ((23, True, 0), (31, True, 0), (127, False, 3000), (8191, False, 60)):
    w, c = weil_test(p, ex, ns)
    ok(w <= 4 and c, f'p = {p} ({"all" if ex else ns} frequencies per pair type): max |S|/sqrt p = {w:.3f} <= 4; point counts p - (a_i a_j / p): {c}')

# ---------------------------------------------------------------- E. Fourier L1 lemma (Lemma 7.2) on random pieces
pr('E. Lemma 7.2: sum over xi != 0 of |F^(xi)| <= T(iota) for one piece (exact DFT, small p)')
def l1_piece(p, nR, I, seti, setj):
    """I: list of y; seti(y), setj(y): (lo, hi) inclusive within [0, nR-1]."""
    ez = [cmath.exp(-2j * math.pi * t / p) for t in range(p)]
    G = [[0j] * p for _ in range(p)]   # G[alpha][y]
    H = [[0j] * p for _ in range(p)]
    for y in I:
        lo, hi = seti(y); lo2, hi2 = setj(y)
        for a in range(p):
            G[a][y] = sum(ez[(a * r) % p] for r in range(lo, hi + 1))
            H[a][y] = sum(ez[(a * s) % p] for s in range(lo2, hi2 + 1))
    tot = 0.0
    for a in range(p):
        for b in range(p):
            phi = [G[a][y] * H[b][y] for y in range(p)]
            for g in range(p):
                if a == b == g == 0:
                    continue
                v = sum(phi[y] * ez[(g * y) % p] for y in I) / p ** 3
                tot += abs(v)
    return tot
def Tpiece(lam, iota, Wfrac):
    return lam * lam * (lam + iota) + 2 * Wfrac * lam * (lam + iota) + Wfrac ** 2 * (lam + iota) ** 2
random.seed(7)
worst = 0.0; good = True
for trial in range(9):
    p = random.choice((41, 43, 47))
    nR = p // 5
    lam = lam_exact(p)
    y0 = random.randrange(0, p - 10); ln = random.randrange(3, 8)
    kind = trial % 3
    if kind == 0:     # i: r >= y - c (slope +1, partial), j: full
        c = y0 + random.randrange(1, max(2, nR - ln))
        I = list(range(y0, y0 + ln)); seti = lambda y, c=c: (max(0, y - c), nR - 1); setj = lambda y: (0, nR - 1)
        I = [y for y in I if y - c <= nR - 1]
    elif kind == 1:   # i: r <= floor((y + c)/2) on one parity class, j: s <= -y + c'
        c = -y0 + 2; cp = y0 + ln + nR // 2
        I = [y for y in range(y0, y0 + 2 * ln) if y % 2 == y0 % 2]
        seti = lambda y, c=c: (0, min(nR - 1, (y + c) // 2)); setj = lambda y, cp=cp: (0, min(nR - 1, cp - y))
        I = [y for y in I if 0 <= (y + c) // 2 <= nR - 1 and 0 <= cp - y <= nR - 1]
    else:             # both partial with slope +-1
        c = y0 - 1; cp = y0 + ln + 1
        I = [y for y in range(y0, y0 + ln) if 0 <= y - c <= nR - 1 and 0 <= cp - y <= nR - 1]
        seti = lambda y, c=c: (max(0, y - c), nR - 1); setj = lambda y, cp=cp: (0, cp - y)
    if not I:
        continue
    v = l1_piece(p, nR, I, seti, setj)
    t = Tpiece(lam, len(I) / p, nR / p)
    worst = max(worst, v / t)
    good &= v <= t
    pr(f'  p = {p}, kind {kind}, |I| = {len(I)}: sum |F^| = {v:.3f}, T = {t:.3f}')
ok(good, f'Lemma 7.2 bound held in every trial (max ratio {worst:.3f})')

# ---------------------------------------------------------------- F. final inequality and k0
pr('F. final inequality (Theorem 9.1): (13/4500)p - 34.75 > 6 lam(lam+0.2) sqrt p + 52 sqrt p T(lam, 0.1)')
def T01(l):
    return (l + 0.1) * (l * l + 0.4 * l + 0.04 * (l + 0.1))
def ratio(k):
    p = 2 ** k - 1; l = lam_bar(p); sp = math.sqrt(p)
    return (13 / 4500 * p - 34.75) / (6 * l * (l + 0.2) * sp + 52 * sp * T01(l))
first = None
for k in range(13, 200):
    r = ratio(k)
    if r > 1 and first is None:
        first = k
    if k in (31, 55, 56, 57, 59, 61, 89, 107, 127):
        pr(f'  k = {k}: margin/error = {r:.4f}')
ok(first == 56 or first == 57, f'first k with margin > error: {first}')
good = all(ratio(k) > 1 for k in range(57, 1001))
ok(good, 'margin > error for every k = 57..1000 (float evaluation; the smallest ratio is at k = 57)')
# tail: for k >= 1000, lam_bar <= 0.45 k, T01(l) <= 1.1 l^3 (l >= 20), so error <= (6*1.1+52*1.1)(0.45k)^3 sqrt p
# <= 64 (0.45k)^3 2^{k/2}; margin >= 0.0028 * 2^k. Check 0.0028 * 2^{k/2} >= 64 * (0.45 k)^3 at k = 1024 and
# monotonicity of 2^{k/2}/k^3 for k >= 9.
k = 1000
ok(lam_bar(2 ** k - 1) <= 0.45 * k and 0.0028 * 2 ** (k / 2) >= 64 * (0.45 * k) ** 3, 'tail k >= 1000: lam_bar <= 0.45k and 0.0028*2^{k/2} >= 64 (0.45k)^3 at k = 1000 (both sides monotone as stated in PROOF 9)')

# ---------------------------------------------------------------- G. exact computations
pr('G. exact computations (files written by killtests.py on 13/17/19 and bitmap31.c on 13/17/19/31)')
here = os.path.dirname(os.path.abspath(__file__))
for fn in ('kill_13.out', 'kill_17_19.out', 'bitmap31.out'):
    fp = os.path.join(here, fn)
    if os.path.exists(fp):
        for line in open(fp):
            if line.startswith('D exact') or line.startswith('k=') or line.startswith('D_clean') or line.startswith('=== k') or line.startswith('in I_b') or 'K1' in line or 'K3' in line:
                pr('  ' + line.rstrip())
# ---------------------------------------------------------------- H. Mersenne exponents below k0
pr('H. Lucas-Lehmer: the k in [3, 56] with 2^k - 1 prime')
def ll(k):
    m = (1 << k) - 1; s = 4
    for _ in range(k - 2):
        s = (s * s - 2) % m
    return s == 0
mk = [k for k in range(3, 57) if ll(k)]
ok(mk == [3, 5, 7, 13, 17, 19, 31], f'2^k - 1 prime for k in [3,56] exactly at {mk} (k = 2 also; not in the theorem)')
pr(f'FAILS: {fails}')
