"""Referee A, PR 72: independent ledger at m = 10^14 (own code; nothing copied from the contribution).

Series: |U^(n)| = |sin(pi a n) sin(pi b n)|/(pi^2 b n^2), summed to N terms with an upward-padded float bound per term
(each |sin| is libm sin of an exactly reduced argument in [0, pi/2], error < 1e-15; padded by 1e-13 absolute, then the
partial sum multiplied by 1 + 1e-9), plus the tails of XII15 Sec. 5 (2/(pi^2 b N), 4/(pi^2 b sqrt N)) computed with a
lower bound for pi.  Every final comparison is reported as (lower bound of margin, upper bound of cost).
Usage: python3 ledger.py N
"""
import math, sys
from fractions import Fraction as Fr

N = int(sys.argv[1]) if len(sys.argv) > 1 else 20000
PI_LO = 3.1415926535897                     # < pi
PI_HI = 3.1415926535898                     # > pi
EPS = 1e-13
M0 = 10**14

def sin_up(k, den):
    k %= den
    k = min(k, den - k)                      # |sin(pi k/den)| = sin(pi*min/den), min/den in [0,1/2]
    return min(1.0, math.sin(math.pi * k / den) + EPS)

_cache = {}
def coeffs(a, b):
    """upper bounds c_j >= |U_{a,b}^(j)|, j = 1..N (list, index 0 unused)"""
    key = (a, b)
    if key in _cache:
        return _cache[key]
    an, ad = a.numerator, a.denominator
    bn, bd = b.numerator, b.denominator
    bl = float(b) * (1 - 1e-15)
    den0 = PI_LO * PI_LO * bl
    c = [0.0] * (N + 1)
    for j in range(1, N + 1):
        c[j] = sin_up(an * j, ad) * sin_up(bn * j, bd) / (den0 * j * j) * (1 + 1e-14)
    _cache[key] = c
    return c

_ncache = {}
def norms(a, b):
    """(S0, S12) upper bounds: sums over n != 0 (both signs) of |U^| and sqrt|n| |U^|"""
    key = (a, b)
    if key in _ncache:
        return _ncache[key]
    assert 0 < b <= a and a + b < 1, (a, b)
    c = coeffs(a, b)
    s0 = 2 * math.fsum(c) * (1 + 1e-9)
    s1 = 2 * math.fsum(c[j] * math.sqrt(j) for j in range(1, N + 1)) * (1 + 1e-9)
    bl = float(b) * (1 - 1e-15)
    s0 += 2 / (PI_LO ** 2 * bl * N) * (1 + 1e-12)
    s1 += 4 / (PI_LO ** 2 * bl * math.isqrt(N)) * (1 + 1e-12)
    _ncache[key] = (s0, s1)
    return s0, s1

def cost(m, d, Q, w, h, p, c, Tlo, sums6=6.0, sums32=5.66, block=100, which='min'):
    """upper bound of (1): off-line error at modulus m, with d, step Q, trapezoids (w,h), (p,c), half-width >= Tlo"""
    u, H1 = norms(w, h)
    v, K1 = norms(p, c)
    wf, pf, cf = float(w), float(p), float(c)
    B0 = (wf + u) * (1 - pf + v)
    B1 = H1 * (1 - pf + v) + (wf + u) * K1
    x = d * Q * Q / m
    A = x ** 0.25 * (1 + 1e-12)
    Y = x ** (1 / 3) * (1 + 1e-12)
    L = block
    a = 2 * pf + 4 * sums6 / (PI_LO ** 2 * cf * L * L)
    z = 2 * math.sqrt(pf / PI_LO) + 4 * sums32 / (PI_LO ** 2 * cf * L ** 1.5)
    ax = A * A * (H1 * (1 - pf) + K1 * wf)
    other = 10 * Y * u * v + A * (a * H1 + z * u)
    if which == 'orig':
        first = A * B1
    elif which == 'new':
        first = ax + other
    else:
        first = min(A * B1, ax + other)
    return (first + math.sqrt(m) * B0 / Tlo) * (1 + 1e-9), dict(A=A, Y=Y, B0=B0, B1=B1, ax=ax, ordinary=10*Y*u*v,
                                                                  exc=A*(a*H1+z*u), tail=math.sqrt(m)*B0/Tlo, u=u, v=v, H1=H1, K1=K1)

# ---------------------------------------------------------------- pass 1
def pass1(m, g, d):
    a0 = 0.035
    T = m / 20 - 3
    e1 = m / (300 * T)
    lam = a0 - (PI_HI ** 2 / 6) * a0 * e1 ** 2 - (1 / (3 * a0 * 3600)) * (1 + (PI_HI ** 2 / 4) * e1 ** 2)
    w, h, p, c = [g * Fr(s) for s in ('0.083999', '0.016', '0.047001', '0.012')]
    ok = (w + h < g * (Fr(1, 10) - Fr(5, m))) and (p - c > g * (Fr(35, 1000) + Fr(2, m)))
    margin = float(w - p) * lam * (1 - 1e-12)
    cst, info = cost(m, d, 1, w, h, p, c, T)
    return ok, margin, cst, info

# ---------------------------------------------------------------- pass 2 rows
def dbar(m, g, Qlo, tlo, thi, rho, nu, alpha=Fr(1, 10)):
    return g * (max(Fr(0), 1 - (alpha - 2 * rho - Fr(9, m)) * tlo) / (2 * Qlo) + Fr(thi, 2 * m) + nu)

def row(m, g, d, Qlo, Qhi, tlo, thi, w, h, p, c, rho, nu, kind):
    w, h, p, c, rho, nu = map(Fr, (w, h, p, c, rho, nu))
    D = dbar(m, g, Qlo, tlo, thi, rho, nu)
    ok = (w + h < g * (Fr(1, 10) - Fr(5, m))) and (p - c >= D + Fr(2 * g, m)) and (p + c < 1)
    f = min(rho / Qhi, nu / thi)
    Tlo = float(f) * m - 1
    cst, info = cost(m, d, Qhi, w, h, p, c, Tlo)
    if kind == 'proj':
        margin = float(w - p)
    elif kind == 'slope':
        margin = float(w - p * (w + h + Fr(1, 4)))
    else:
        margin = float(w * (1 - p))
    return ok, margin * (1 - 1e-12), cst, info, D

def least_m(fn, lo=1e10, hi=1e14):
    """least m (to 0.1%) such that fn(m) holds, assuming monotone; returns None if fails at hi"""
    if not fn(int(hi)):
        return None
    if fn(int(lo)):
        return lo
    while hi / lo > 1.001:
        mid = math.sqrt(lo * hi)
        if fn(int(mid)):
            hi = mid
        else:
            lo = mid
    return hi

lines = []
def report(name, ok, margin, cst, extra=''):
    flag = 'OK' if (ok and margin > cst) else 'FAIL'
    lines.append((name, margin, cst))
    print(f"{name:40s} admissible={ok} margin={margin*1e6:10.3f} cost={cst*1e6:10.3f} ratio={margin/cst:7.4f} {flag} {extra}", flush=True)

if __name__ == '__main__':
    m = M0
    print('N =', N)
    # pass 1, all eight (g,d)
    for g, d in [(1, 1), (3, 3), (4, 4), (4, 8), (7, 7), (8, 8), (9, 9), (9, 27)]:
        ok, mg, cs, info = pass1(m, g, d)
        lm = least_m(lambda mm: (lambda r: r[0] and r[1] > r[2])(pass1(mm, g, d)))
        report(f'P1 g={g} d={d}', ok, mg, cs, f"least m {lm:.3g}" if lm else 'least m >1e14')
        if g == 1:
            print('   detail', {k: round(v, 9) for k, v in info.items()})
            # what the old estimate alone gives
            c_old, _ = cost(m, d, 1, *[g * Fr(s) for s in ('0.083999', '0.016', '0.047001', '0.012')], m / 20 - 3, which='orig')
            print('   old estimate A*B1 + tail =', round(c_old * 1e6, 3), 'millionths')
    # unit pass 2
    U = [('U large Q', 16, 60, 1, 13, '.075', '.024', '.052', '.019', '.003', '.004', 'proj'),
         ('U medium Q', 8, 15, 1, 13, '.090', '.0099', '.070', '.009', '.001', '.003', 'proj'),
         ('U large t', 1, 60, 14, 300, '.080', '.019', '.035', '.020', '.006', '.014', 'proj'),
         ('U (4,4)', 4, 4, 4, 4, '.094', '.0059', '.082', '.0054', '.0005', '.0008', 'proj'),
         ('U 5..7', 5, 7, 5, 7, '.089', '.010', '.066', '.011', '.001', '.002', 'proj'),
         ('U line Q<=7 t<=13', 1, 7, 1, 13, '.088', '.011', '.5', '.04', '.0005', '.002', 'zero'),
         ('U slope (1,8)', 1, 1, 8, 8, '.0899', '.01', '.117', '.01', '.0005', '.002', 'slope')]
    for (name, Qa, Qb, ta, tb, w, h, p, c, rho, nu, kind) in U:
        ok, mg, cs, info, D = row(m, 1, 1, Qa, Qb, ta, tb, w, h, p, c, rho, nu, kind)
        lm = least_m(lambda mm: (lambda r: r[0] and r[1] > r[2])(row(mm, 1, 1, Qa, Qb, ta, tb, w, h, p, c, rho, nu, kind)))
        report(name, ok, mg, cs, (f"least m {lm:.3g}" if lm else 'least m >1e14') + f" D={float(D):.6f}")
        if kind == 'zero':
            mu = mg - cs
            J = math.ceil(0.5294 / mu)
            print('   mu=', mu, 'J needed', 0.5294 / mu, 'J used 18 ok' if 0.5294 / mu <= 18 else 'J=18 FAILS',
                  'resultant', 18 ** 3 * 7 ** 3 * 13 * (13 ** 2 + 7 ** 2), '< M' if 18 ** 3 * 7 ** 3 * 13 * (13 ** 2 + 7 ** 2) < M0 else 'NOT < M')
    print('2 zeta(3/2)/pi^2 =', 2 * 2.6123753486854883 / PI_LO ** 2)

# ---------------------------------------------------------------- part 2: diagonal, nonunits, (4,2,4)
def icbrt(n):
    r = round(abs(n) ** (1 / 3))
    for s in (r - 1, r, r + 1):
        if s >= 0 and s ** 3 == abs(n):
            return s
    return None

def rational_cube(fr):
    return icbrt(fr.numerator) is not None and icbrt(fr.denominator) is not None

def part2(m=M0):
    # diagonal tests, units, line (1,-1)
    for Q, p, c in [(1, '.493', '.04'), (2, '.213', '.01'), (3, '.13', '.01')]:
        w, h = Fr('.093999'), Fr('.006')
        p, c = Fr(p), Fr(c)
        ok, mg, cs, info, D = row(m, 1, 1, Q, Q, Q, Q, w, h, p, c, '.0005', '.002', 'zero')
        report(f'diag Q={Q}', ok, mg, cs, f"D={float(D):.6f}")
        cu = coeffs(w, h); cp = coeffs(p, c)
        a = [0.0] + [2 * cu[j] * cp[j] for j in range(1, N + 1)]
        top = math.fsum(math.sqrt(j) * a[j] for j in range(1, N + 1)) * (1 + 1e-9) + 4 / (PI_LO ** 2 * math.isqrt(N))
        cap = int((top / (mg - cs)) ** 2)
        Tlo = 0.0005 / Q * m - 1
        surv = []
        for r in range(1, cap + 1):
            wsum = math.fsum(a[j] * math.sqrt(math.gcd(j, r) / r) for j in range(1, N + 1)) * (1 + 1e-9) + 2 / (PI_LO ** 2 * N)
            errp = (Q * math.sqrt(r / m) * info['B1'] + math.sqrt(m) * info['B0'] / Tlo) * (1 + 1e-9)
            if not (mg > errp + wsum):
                surv.append(r)
        print(f'   Q={Q} cap={cap} survivors={surv}', flush=True)
    # nonunits
    G = {3: (3, 3), 4: (8, 2), 7: (7, 7), 8: (8, 8), 9: (27, 3)}
    keep = {(3, 1, 3), (4, 1, 2), (4, 1, 4), (4, 2, 4), (7, 1, 7), (8, 1, 8), (9, 1, 3), (9, 1, 6), (9, 2, 3), (9, 2, 6), (9, 3, 3)}
    total = 0
    for g, (d, step) in G.items():
        for (nm, Qa, Qb, ta, tb, tup) in [('Q8+', 8, 60, 1, 13, ('.086', '.013', '.073', '.010')),
                                         ('t14+', 1, 60, 14, 300, ('.080', '.019', '.035', '.020'))]:
            w, h, p, c = [g * Fr(s) for s in tup]
            rho, nu = ('.003', '.004') if nm == 'Q8+' else ('.006', '.014')
            ok, mg, cs, info, D = row(m, g, d, Qa, Qb, ta, tb, w, h, p, c, rho, nu, 'proj')
            lm = least_m(lambda mm: (lambda r: r[0] and r[1] > r[2])(row(mm, g, d, Qa, Qb, ta, tb, w, h, p, c, rho, nu, 'proj')))
            report(f'NU {nm} g={g} d={d}', ok, mg, cs, f"least m {lm:.3g}" if lm else 'least m >1e14')
        spec = {3: (1, 7, 9, 13, ('.26', '.039', '.215', '.03')), 4: (3, 7, 6, 13, ('.35', '.049', '.32', '.03')),
                9: (3, 7, 9, 13, ('.70', '.10', '.4', '.10'))}
        if g in spec:
            Qa, Qb, ta, tb, tup = spec[g]
            ok, mg, cs, info, D = row(m, g, d, Qa, Qb, ta, tb, *tup, '.001', '.002', 'proj')
            lm = least_m(lambda mm: (lambda r: r[0] and r[1] > r[2])(row(mm, g, d, Qa, Qb, ta, tb, *tup, '.001', '.002', 'proj')))
            report(f'NU proj g={g} Q{Qa}..{Qb} t{ta}..{tb}', ok, mg, cs, (f"least m {lm:.3g}" if lm else 'least m >1e14') + f' D={float(D):.5f}')
        # the remaining box
        todo = []
        for Q in range(1, 8):
            for t in range(step, 14, step):
                if (g, Q, t) in keep:
                    continue
                if g in spec:
                    Qa, Qb, ta, tb, _ = spec[g]
                    if Qa <= Q <= Qb and ta <= t <= tb:
                        continue
                todo.append((Q, t))
        bad = [(Q, t) for (Q, t) in todo if rational_cube(Fr(t * t, Q * Q * g))]
        keepcube = [(Q, t) for (gg, Q, t) in keep if gg == g and rational_cube(Fr(t * t, Q * Q * g))]
        Dmax = max(dbar(m, g, Q, t, t, Fr('.0005'), Fr('.001')) for (Q, t) in todo)
        w, h = Fr('.085') * g, Fr('.014') * g
        p, c = Fr('.89'), Fr('.035')
        okp = (w + h < g * (Fr(1, 10) - Fr(5, m))) and (p - c >= Dmax + Fr(2 * g, m)) and p + c < 1
        f = min(Fr('.0005') / 7, Fr('.001') / 13)
        cs, info = cost(m, d, 7, w, h, p, c, float(f) * m - 1)
        mg = float(w * (1 - p)) * (1 - 1e-12)
        report(f'NU zero-mode g={g} ({len(todo)} pairs)', okp, mg, cs, f'Dmax={float(Dmax):.5f} cube-pairs among todo={bad} kept rational-cube={keepcube}')
        J = math.ceil(0.5294 / (mg - cs))
        res = J ** 3 * 7 ** 3 * 13 * g * ((13 * g) ** 2 + 49 * g ** 3)
        print(f'   J={J} resultant bound {res:.3e} {"< M" if res < M0 else "NOT < M"}', flush=True)
        def zfn(mm, g=g, d=d, todo=todo):
            Dm = max(dbar(mm, g, Q, t, t, Fr('.0005'), Fr('.001')) for (Q, t) in todo)
            w, h = Fr('.085') * g, Fr('.014') * g
            ok = (w + h < g * (Fr(1, 10) - Fr(5, mm))) and (Fr('.89') - Fr('.035') >= Dm + Fr(2 * g, mm))
            cs, _ = cost(mm, d, 7, w, h, Fr('.89'), Fr('.035'), float(min(Fr('.0005') / 7, Fr('.001') / 13)) * mm - 1)
            mg = float(w * (1 - Fr('.89')))
            if not ok or mg <= cs:
                return False
            J = math.ceil(0.5294 / (mg - cs))
            return J ** 3 * 7 ** 3 * 13 * g * ((13 * g) ** 2 + 49 * g ** 3) < mm
        lm = least_m(zfn)
        print(f'   zero-mode+resultant least m {lm:.3g}' if lm else '   least m > 1e14', flush=True)
        total += len(todo)
    print('total noncube pairs', total)
    # (4,2,4) at the bar .1 (Sec. 5, fours)
    ok, mg, cs, info, D = row(m, 4, 8, 2, 2, 4, 4, '.35', '.049', '.66', '.035', '.001', '.001', 'zero')
    report('fours (4,2,4) zero mode', ok, mg, cs, f'D={float(D):.5f}')
    N0 = 0.5294 / (mg - cs)
    print('   J needed', N0, 'r cap', N0 ** 2, 'resultant', 5 ** 3 * 2 ** 3 * 16 * (16 ** 2 + 4 * 4 ** 3))

if __name__ == '__main__':
    part2()

# ---------------------------------------------------------------- part 3: #68 rows at 10^14 with the cost (1)
def seven_rows(m=M0):
    a0 = 0.026
    e1 = 1 / (400 * 0.0424)
    lam = a0 * (1 - PI_HI ** 2 * e1 ** 2 / 6) - (1 + PI_HI ** 2 * e1 ** 2 / 4) / (3 * a0 * 6400)
    al, be = Fr('.115'), Fr('.085')
    def d0_second(alpha, rho, Q, U0, f):
        return 7 * (max(Fr(0), 1 - (alpha - 2 * rho - Fr(9, m)) * U0) / (2 * Q) + Fr(U0, 2 * m) + f * U0)
    rows = [
        # name, g(square), bar, q, f, d0, (w,h,p,r), margin kind, trim check (q*T + q/2 <= trim*m)
        ('extraction', 7, be, 1, Fr('.0424'), 7 * Fr('.026'), ('.45', '.14', '.25', '.065'), 'lam', None),
        ('long', 7, al, 1, Fr('.00004'), d0_second(al, Fr('.0001'), 1, 7, Fr('.00004')), ('.78', '.024', '.736', '.024'), 'proj', (1, Fr('.0001'))),
        ('short Q=3', 7, be, 3, Fr('.00004'), d0_second(be, Fr('.001'), 3, 7, Fr('.00004')), ('.56', '.03', '.52', '.026'), 'proj', (3, Fr('.001'))),
        ('short 4<=Q<=80', 7, be, 80, Fr('.00001'), d0_second(be, Fr('.001'), 4, 7, Fr('.00001')), ('.50', '.09', '.43', '.05'), 'proj', (80, Fr('.001'))),
        ('short 14<=U0<=400', 7, be, 80, Fr('.00001'), d0_second(be, Fr('.001'), 1, 14, Fr('.00001')) - 7 * Fr(14, 2 * m) + 7 * Fr(400, 2 * m) + 7 * Fr('.00001') * (400 - 14), ('.50', '.09', '.43', '.05'), 'proj', (80, Fr('.001'))),
        ('cross g=1', 1, be, 8, Fr('.00002'), 392 * (Fr('.00002') + Fr(1, m)), ('.06', '.024', '.03', '.02'), 'proj', (8, Fr('.001'))),
        ('cross g=4', 4, be, 8, Fr('.00002'), 392 * (Fr('.00002') + Fr(1, m)), ('.06', '.024', '.03', '.02'), 'proj', (8, Fr('.001'))),
        ('interior', 7, be, 1, Fr('.00002'), 245 * (Fr('.00002') + Fr(1, m)), ('.50', '.09', '.43', '.05'), 'proj', (1, Fr('.001'))),
    ]
    for (name, g, bar, q, f, d0, tup, kind, trim) in rows:
        w, h, p, r = map(Fr, tup)
        ok = (w + h <= g * (bar - Fr(5, m))) and (p - r >= d0 + Fr(2 * g, m)) and (p + r < 1) and (w + h < 1)
        if trim:
            qq, tr = trim
            ok = ok and (qq * f * m + qq < tr * m)
        Tlo = float(f) * m - 1
        cs, info = cost(m, 7, q, w, h, p, r, Tlo)
        mg = float(w - p) * (lam if kind == 'lam' else 1.0) * (1 - 1e-12)
        report(f'#68 {name}', ok, mg, cs, f'd0={float(d0):.6f} plateau={float(p - r):.6f}')
    print('span checks: 49*(.098-24/M) =', float(49 * (Fr('.098') - Fr(24, m))), '> 4;  245*(.083-9/M) =', float(245 * (Fr('.083') - Fr(9, m))), '> 7')
    print('7*2^43 =', 7 * 2 ** 43, ' 7*2^44 =', 7 * 2 ** 44)

if __name__ == '__main__':
    seven_rows()
    # sharper constants for the binding lines: exact sums for (j-1/2)^-2 and ^-3/2
    print('--- sensitivity: pass 1 g=1 with exact block sums pi^2/2 and 2^1.5*(1-2^-1.5)*zeta(1.5)')
    w, h, p, c = [Fr(s) for s in ('0.083999', '0.016', '0.047001', '0.012')]
    z15 = 2.6123753486854883
    cs, _ = cost(M0, 1, 1, w, h, p, c, M0 / 20 - 3, sums6=PI_HI ** 2 / 2, sums32=2 ** 1.5 * (1 - 2 ** -1.5) * z15)
    print('   P1 g=1 cost', cs * 1e6)
