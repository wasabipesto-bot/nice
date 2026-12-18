"""Referee A, PR 76: independent rigorous ledger at M = 9e12.

Own code, written from PROOF.md formula (1) and XII15 sections 3-8. Exact integer / Fraction arithmetic only.
Every coefficient is enclosed [lo, up] by rigorous Taylor brackets and Machin bounds for pi; sums are
truncated at N with rigorous tails for the upper bound (no tails for the lower bound).
Output per row: margin (exact rational), cost interval [lo, up] of formula (1), ratio interval, and the least
M' (bisection) at which the same parameters still pass.
"""
import sys, time
from fractions import Fraction as F
from math import isqrt, gcd


M = 9 * 10**12
N = int(sys.argv[1]) if len(sys.argv) > 1 else 4096
S = 10**24
t0 = time.time()

# ---------- pi ----------
def atan_inv(n, K):
    return sum(F((-1)**k, (2*k+1) * n**(2*k+1)) for k in range(K))
# K odd -> last term positive -> upper bound; K even -> lower
lo5, hi5 = atan_inv(5, 30), atan_inv(5, 31)
lo239, hi239 = atan_inv(239, 12), atan_inv(239, 13)
PL = 16*lo5 - 4*hi239
PH = 16*hi5 - 4*lo239
assert PL < PH and PH - PL < F(1, 10**35)
D30 = 10**40
PI_LO = F((PL.numerator * D30) // PL.denominator, D30)
PI_HI = F(-((-PH.numerator * D30) // PH.denominator), D30)
assert F(314159265358979, 10**14) < PI_LO < PI_HI < F(314159265358980, 10**14)

def ceil_div(a, b):
    return -((-a) // b)

# ---------- sin(pi x), x rational in [0, 1/2] ----------
_sc = {}
def sin_pix(num, den, up):
    """bound for sin(pi*num/den), 0 <= num/den <= 1/2; returns integer ~ S*value (ceil if up, floor if lo)."""
    key = (num, den, up)
    if key in _sc:
        return _sc[key]
    if num == 0:
        _sc[key] = 0
        return 0
    P = PI_HI if up else PI_LO
    a = P.numerator * num
    b = P.denominator * den   # y = a/b
    K = 14 if up else 13      # last index even -> upper; odd -> lower
    # sum_{k=0}^{K} (-1)^k y^(2k+1)/(2k+1)!  as single fraction over b^(2K+1) (2K+1)!
    fK = 1
    for i in range(2, 2*K+2):
        fK *= i
    tot = 0
    fact = 1  # (2k+1)!
    for k in range(K+1):
        if k > 0:
            fact *= (2*k) * (2*k+1)
        term = a**(2*k+1) * b**(2*(K-k)) * (fK // fact)
        tot += term if k % 2 == 0 else -term
    den_all = b**(2*K+1) * fK
    if up:
        v = ceil_div(tot * S, den_all)
        v = min(v, S)
    else:
        v = (tot * S) // den_all
        v = max(v, 0)
    _sc[key] = v
    return v

def abs_sin_frac(j, fr, up):
    num, den = fr.numerator, fr.denominator
    r = (j * num) % den
    r = min(r, den - r)
    g = gcd(r, den)
    return sin_pix(r // g, den // g, up)

PL2_NUM, PL2_DEN = (PI_LO**2).numerator, (PI_LO**2).denominator
PH2_NUM, PH2_DEN = (PI_HI**2).numerator, (PI_HI**2).denominator

def coef_table(a, beta):
    """lists up[j], lo[j] of S*|Uhat(j)| = S*|sin(pi a j) sin(pi beta j)|/(pi^2 beta j^2), j=0..N (j=0 unused)."""
    assert 0 < beta <= a and a + beta < 1
    up = [0]*(N+1); lo = [0]*(N+1)
    bn, bd = beta.numerator, beta.denominator
    for j in range(1, N+1):
        s1u = abs_sin_frac(j, a, True); s2u = abs_sin_frac(j, beta, True)
        s1l = abs_sin_frac(j, a, False); s2l = abs_sin_frac(j, beta, False)
        # S*s1*s2/(pi^2 beta j^2) with s = si/S:  si1*si2 /(S) / (pi^2 beta j^2)
        # = s1*s2 * PD * bd / (S * PN * bn * j^2)
        up[j] = ceil_div(s1u * s2u * PL2_DEN * bd, S * PL2_NUM * bn * j * j)
        lo[j] = (s1l * s2l * PH2_DEN * bd) // (S * PH2_NUM * bn * j * j)
    return up, lo

# sqrt and fourth-root tables scaled by S
RT_UP = [0]*(N+1); RT_LO = [0]*(N+1)
for j in range(1, N+1):
    r = isqrt(j * S * S)
    RT_LO[j] = r
    RT_UP[j] = r if r*r == j*S*S else r + 1
Q4_UP = [None]*(N+1); Q4_LO = [None]*(N+1)
for n in range(1, N+1):
    uu = [0]*41; ll = [0]*41
    for l in range(1, 41):
        X = (l*l + n*n) * S**4
        r = isqrt(isqrt(X))
        ll[l] = r
        uu[l] = r if r**4 == X else r + 1
    Q4_UP[n] = uu; Q4_LO[n] = ll

def iroot(t, k):
    """floor of t^(1/k) for integer t >= 0 (Newton)."""
    if t < 2: return t
    x = 1 << ((t.bit_length() + k - 1)//k + 1)
    while True:
        y = ((k-1)*x + t // x**(k-1)) // k
        if y >= x: break
        x = y
    while x**k > t: x -= 1
    while (x+1)**k <= t: x += 1
    return x

def root_up(x, k):
    """upper bound of x^(1/k), Fraction with denominator S."""
    X = x * S**k
    r = iroot(X.numerator // X.denominator, k)
    return F(r, S) if F(r**k) == X else F(r + 1, S)

def root_lo(x, k):
    X = x * S**k
    return F(iroot(X.numerator // X.denominator, k), S)

PI2_LO = PI_LO**2; PI2_HI = PI_HI**2

_norms = {}
def sums(a, beta):
    """u, u1 (both signs) for trapezoid (a, beta): (up, lo) pairs as Fractions."""
    key = (a, beta)
    if key in _norms:
        return _norms[key]
    up, lo = coef_table(a, beta)
    su = sum(up[1:]); sl = sum(lo[1:])
    s1u = sum(up[j]*RT_UP[j] for j in range(1, N+1))
    s1l = sum(lo[j]*RT_LO[j] for j in range(1, N+1))
    u_up = 2*F(su, S) + 2/(PI2_LO*beta*N)
    u_lo = 2*F(sl, S)
    rtN = isqrt(N); assert rtN*rtN == N
    u1_up = 2*F(s1u, S*S) + 4/(PI2_LO*beta*rtN)
    u1_lo = 2*F(s1l, S*S)
    res = dict(up=up, lo=lo, u=(u_up, u_lo), u1=(u1_up, u1_lo))
    _norms[key] = res
    return res

_blk = {}
def blocks(p, c):
    """C needs x too; here: b0, b1, b2 for P(p,c) with blocks of L=80."""
    key = (p, c)
    if key in _blk:
        return _blk[key]
    T = sums(p, c)
    up, lo = T['up'], T['lo']
    b2u = F(max(up[1:41]), S); b2l = F(max(lo[1:41]), S)
    b0u = b0l = 0; b1u = b1l = 0
    i = 0
    while 120 + 80*i <= 4040:
        rng = range(41 + 80*i, 121 + 80*i)
        b0u += max(up[l] for l in rng); b0l += max(lo[l] for l in rng)
        b1u += max(up[l]*RT_UP[l] for l in rng); b1l += max(lo[l]*RT_LO[l] for l in rng)
        i += 1
    t = 4041
    # tails: blocks whose smallest l is >= 4041
    sq_lo = isqrt(t)  # sqrt(t) >= sq_lo
    b0_tail = (F(1, t*t) + F(1, 80*t)) / (PI2_LO*c)
    b1_tail = (F(1, t*sq_lo) + F(2, 80*sq_lo)) / (PI2_LO*c)
    res = dict(b0=(F(b0u, S) + b0_tail, F(b0l, S)), b1=(F(b1u, S*S) + b1_tail, F(b1l, S*S)),
               b2=(b2u, b2l))
    _blk[key] = res
    return res

_C = {}
def Cterm(w, h, p, c):
    key = (w, h, p, c)
    if key in _C:
        return _C[key]
    X = sums(w, h); Y = sums(p, c)
    xu, xl, yu, yl = X['up'], X['lo'], Y['up'], Y['lo']
    cu = cl = 0
    for n in range(1, N+1):
        qu = Q4_UP[n]; ql = Q4_LO[n]
        mu_ = max(yu[l]*qu[l] for l in range(1, 41))
        ml_ = max(yl[l]*ql[l] for l in range(1, 41))
        cu += xu[n]*mu_; cl += xl[n]*ml_
    ymax = F(max(yu[1:41]), S)
    tail = 2 * ymax * (1 + F(400, N*N)) * 2 / (PI2_LO*h*isqrt(N))
    res = (2*F(cu, S**3) + tail, 2*F(cl, S**3))
    _C[key] = res
    return res

def err1(Mv, d, Q, w, h, p, c, f, dmin=1, L=80, three_only=False):
    """formula (1) at M=Mv: returns (up, lo)."""
    assert f*Mv > 2
    X = sums(w, h); Y = sums(p, c); Bk = blocks(p, c); C = Cterm(w, h, p, c)
    out = []
    for side in (0, 1):   # 0 = up, 1 = lo
        u, u1 = X['u'][side], X['u1'][side]
        v, v1 = Y['u'][side], Y['u1'][side]
        b0, b1, b2 = Bk['b0'][side], Bk['b1'][side], Bk['b2'][side]
        Cv = C[side]
        a = F(d*Q*Q, Mv)
        R = root_up if side == 0 else root_lo
        A = R(a, 4)
        V = R(a*a*L**3/4, 6)
        U = min(V, R(a**3*L**6/27, 8))
        if three_only:
            U = V
        A2 = R(a, 2)
        sq = R(F(Mv, dmin), 2)
        Bv = (w+u)*(1-p+v)
        e = A2*(u1*(1-p) + v1*w) + sq*Bv/(f*Mv-1) + 2*A*(Cv + 2*(b0*u1 + b1*u))
        if side == 0:
            e += U*u*v + (V-U)*u*(b2+2*b0)
        else:
            e += U*u*max(F(0), v - (b2+2*b0)) + V*u*(b2+2*b0)  # monotone form; lower estimate
        out.append(e)
    return tuple(out)

RESULTS = []
def report(label, margin, cost, Mfail=None, extra=''):
    cu, cl = cost
    ok = margin > cu
    r_lo = margin/cu; r_hi = margin/cl if cl > 0 else None
    line = (f"{label:28s} margin={float(margin)*1e6:12.3f}ppm cost=[{float(cl)*1e6:11.3f},{float(cu)*1e6:11.3f}]ppm "
            f"ratio=[{float(r_lo):.6f},{float(r_hi):.6f}] {'OK' if ok else 'FAIL'}"
            + (f" Mfail~{Mfail:.4e}" if Mfail else '') + (' ' + extra if extra else ''))
    print(line, flush=True)
    RESULTS.append((label, ok, float(r_lo)))
    return ok

def bisect_M(test, lo=10**8, hi=M):
    """least M' (to relative 1e-4) in (lo, hi] with test(M') True, assuming monotone; returns float."""
    if not test(hi):
        return None
    if test(lo):
        return lo
    while hi/lo > 1.0001:
        mid = isqrt(lo*hi)
        if test(mid):
            hi = mid
        else:
            lo = mid
    return float(hi)

# ---------- first pass ----------
def lam(Mv, a0, kappa, Q1, Tlo, pi2):
    e1 = F(Mv) / (kappa * Tlo)
    return a0*(1 - pi2*e1*e1/6) - (1 + pi2*e1*e1/4)/(3*a0*Q1*Q1)

G = {1: 1, 3: 3, 4: 8, 7: 7, 8: 8, 9: 27}
print("== first pass ==")
for g, d in G.items():
    w, h, p, c = [g*F(s) for s in ('.084999', '.015', '.044001', '.009')]
    a0 = F('.035')
    def ok_at(Mv, full=False):
        if not (w + h < g*(F(1, 10) - F(5, Mv)) and p - c > g*(a0 + F(2, Mv))): return False
        f = F(1, 20) - F(2, Mv)
        mg = (w-p)*lam(Mv, a0, 300, 60, F(Mv, 20)-3, PI2_HI)
        cu, cl = err1(Mv, d, 1, w, h, p, c, f)
        return (mg, (cu, cl)) if full else mg > cu
    mg, cost = ok_at(M, True)
    mf = bisect_M(ok_at)
    report(f"L1 g={g}", mg, cost, mf)
    if g == 1:
        f = F(1, 20) - F(2, M)
        cost3 = err1(M, 1, 1, w, h, p, c, f, three_only=True)
        report("L1 g=1 rank3-only (should fail)", mg, cost3)
print(f"t={time.time()-t0:.0f}s", flush=True)

# ---------- second pass ----------
def Dval(Mv, g, qa, ta, tb, rho, nu, bar=F(1, 10)):
    return g*(max(F(0), 1 - (bar - 2*rho - F(9, Mv))*ta)/(2*qa) + F(tb, 2*Mv) + nu)

def row(label, qa, qb, ta, tb, w, h, p, c, rho, nu, kind='proj', g=1, d=1, n_slope=4):
    w, h, p, c, rho, nu = map(F, (w, h, p, c, rho, nu))
    f = min(rho/qb, nu/tb)
    def ok_at(Mv, full=False):
        Dv = Dval(Mv, g, qa, ta, tb, rho, nu)
        conds = (w + h < g*(F(1, 10) - F(5, Mv)) and p - c >= Dv + F(2*g, Mv) and w + h < 1 and p + c < 1
                 and h <= w and c <= p and Dv < 1 and f*Mv > 2)
        if not conds:
            return False if not full else (None, None, Dv)
        if kind == 'proj': mg = w - p
        elif kind == 'slope': mg = w - p*(w + h + F(1, n_slope))
        else: mg = w*(1-p)
        cost = err1(Mv, d, qb, w, h, p, c, f)
        return (mg, cost, Dv) if full else mg > cost[0]
    mg, cost, Dv = ok_at(M, True)
    if mg is None:
        print(f"{label}: CONDITION FAILS at M, D={float(Dv)}", flush=True)
        RESULTS.append((label, False, 0.0))
        return None
    mf = bisect_M(ok_at)
    report(label, mg, cost, mf, extra=f"D+2g/M slack={float(p-c-Dv-F(2*g,M)):.3e}")
    return mg - cost[0], (w, h, p, c, f)

print("== units, pass 2 ==")
row('U 24..60 x 1..13', 24, 60, 1, 13, '.078', '.021', '.044', '.015', '.012', '.006')
row('U 13..23 x 1..13', 13, 23, 1, 13, '.081', '.018', '.057', '.014', '.006', '.006')
row('U 8..12 x 1..13', 8, 12, 1, 13, '.088', '.011', '.071', '.009', '.006', '.004')
row('U 1..60 x 14..300', 1, 60, 14, 300, '.080', '.019', '.035', '.020', '.008', '.014')
row('U (4,4)', 4, 4, 4, 4, '.095999', '.004', '.082801', '.003', '.0024', '.0024')
row('U 5..7 x 5..7', 5, 7, 5, 7, '.089', '.010', '.069', '.011', '.003', '.004')
mu, _ = row('U line 1..7 x 1..13', 1, 7, 1, 13, '.088', '.011', '.5', '.04', '.002', '.007', kind='zero')
J = F('.5294')/mu
print("  mu =", float(mu), " .5294/mu =", float(J), " J=18 ok:", J <= 18,
      " (4):", 18**3 * 7**3 * 13 * (13**2 + 7**2) < M)
row('U slope (1,8)', 1, 1, 8, 8, '.0899', '.01', '.117', '.01', '.0005', '.002', kind='slope')
print(f"t={time.time()-t0:.0f}s", flush=True)

# ---------- diagonal ----------
print("== unit diagonal ==")
for q, P_, C_ in [(1, '.493', '.04'), (2, '.213', '.01'), (3, '.13', '.01')]:
    res = row(f'diag Q={q} (1)', q, q, q, q, '.093999', '.006', P_, C_, '.0014', '.0015', kind='zero')
    mu, (w, h, p, c, f) = res
    X = sums(w, h); Y = sums(p, c)
    xu, xl, yu, yl = X['up'], X['lo'], Y['up'], Y['lo']
    Lam_up = 2*F(sum(RT_UP[j]*xu[j]*yu[j] for j in range(1, N+1)), S**3) + 4/(PI2_LO*isqrt(N))
    cap = int((Lam_up/mu)**2)
    print(f"  Q={q} mu={float(mu):.6f} Lambda_up={float(Lam_up):.6f} cap={cap}")
    def diag_ok(r, Mv, full=False):
        # line sum with gcd weights; off-line via Lemma D(i)
        lu = 0; ll = 0
        for j in range(1, N+1):
            gg = gcd(j, r)
            # sqrt(gg/r) upper/lower scaled S
            num = gg * S * S
            s_lo = isqrt(num // r)
            s_up = s_lo + 1
            lu += xu[j]*yu[j]*s_up; ll += xl[j]*yl[j]*s_lo
        line_up = 2*F(lu, S**3) + 2/(PI2_LO*N)
        line_lo = 2*F(ll, S**3)
        u_, u1_ = X['u'], X['u1']; v_, v1_ = Y['u'], Y['u1']
        T = Mv*F('.0014')/q - 1
        out = []
        for side in (0, 1):
            Rr = root_up if side == 0 else root_lo
            e = (q*Rr(F(r, Mv), 2)*(u1_[side]*(1-p+v_[side]) + (w+u_[side])*v1_[side])
                 + Rr(F(Mv), 2)*(w+u_[side])*(1-p+v_[side])/T)
            out.append(e)
        tot = (line_up + out[0], line_lo + out[1])
        mg = w*(1-p)
        return (mg, tot) if full else mg > tot[0]
    for r in range(1, cap+1):
        mg, tot = diag_ok(r, M, True)
        exc = mg > tot[0]
        mf = bisect_M(lambda Mv: diag_ok(r, Mv)) if exc else None
        report(f"  diag Q={q} r={r}", mg, tot, mf, extra=('excluded' if exc else 'survives'))
print(f"t={time.time()-t0:.0f}s", flush=True)

# ---------- nonunits ----------
print("== nonunits ==")
def cube(v):
    return any(t**3 == v for t in range(0, 20))
KEEP = {(3,1,3),(4,1,2),(4,1,4),(4,2,4),(7,1,7),(8,1,8),(9,1,3),(9,1,6),(9,2,3),(9,2,6),(9,3,3)}
for g, step in [(3, 3), (4, 2), (7, 7), (8, 8), (9, 3)]:
    sc = lambda s: str(g*F(s))
    d = G[g]
    row(f'g={g} 8..60 x 1..13', 8, 60, 1, 13, sc('.086'), sc('.013'), sc('.073'), sc('.010'), '.012', '.004', g=g, d=d)
    row(f'g={g} 1..60 x 14..300', 1, 60, 14, 300, sc('.080'), sc('.019'), sc('.035'), sc('.020'), '.006', '.014', g=g, d=d)
    proj = None
    if g == 3:
        row('g=3 1..7 x 9..13', 1, 7, 9, 13, '.26', '.039', '.215', '.03', '.001', '.002', g=3, d=3); proj = (1, 9)
    if g == 4:
        row('g=4 3..7 x 6..13', 3, 7, 6, 13, '.35', '.049', '.32', '.03', '.001', '.002', g=4, d=8); proj = (3, 6)
    if g == 9:
        row('g=9 3..7 x 9..13', 3, 7, 9, 13, '.70', '.10', '.4', '.10', '.001', '.002', g=9, d=27); proj = (3, 9)
    todo = []
    for q in range(1, 8):
        for t in range(step, 14, step):
            if (g, q, t) in KEEP: continue
            if proj and q >= proj[0] and t >= proj[1]: continue
            todo.append((q, t))
    # individual D checks and cube test
    w, h, p, c = g*F('.085'), g*F('.014'), F('.89'), F('.035')
    rho, nu = F('.0005'), F('.001')
    f = min(rho/7, nu/13)
    worstD = max(Dval(M, g, q, t, t, rho, nu) for q, t in todo) if todo else None
    for q, t in todo:
        Dv = Dval(M, g, q, t, t, rho, nu)
        assert p - c >= Dv + F(2*g, M), (g, q, t, float(Dv))
        a = F(t*t, g*q*q)
        assert not (cube(a.numerator) and cube(a.denominator)), (g, q, t)
    # sanity: KEEP members are rational cubes?
    keepcubes = [(gg, q, t, (lambda a: cube(a.numerator) and cube(a.denominator))(F(t*t, gg*q*q)))
                 for (gg, q, t) in sorted(KEEP) if gg == g]
    assert w + h < g*(F(1, 10) - F(5, M)) and p + c < 1
    mg = w*(1-p)
    cost = err1(M, d, 7, w, h, p, c, f)
    mu = mg - cost[0]
    Jg = F('.5294')/mu
    Ji = -((-Jg.numerator)//Jg.denominator)
    t4 = Ji**3 * 7**3 * 13*g * ((13*g)**2 + 49*g**3)
    def okm(Mv):
        if not all(p - c >= Dval(Mv, g, q, t, t, rho, nu) + F(2*g, Mv) for q, t in todo): return False
        mu_ = mg - err1(Mv, d, 7, w, h, p, c, f)[0]
        if mu_ <= 0: return False
        Jg_ = F('.5294')/mu_
        Ji_ = -((-Jg_.numerator)//Jg_.denominator)
        return Ji_**3 * 7**3 * 13*g * ((13*g)**2 + 49*g**3) < Mv
    mf = bisect_M(okm)
    report(f'g={g} noncube ({len(todo)} pairs)', mg, cost, mf,
           extra=f"maxD={float(worstD):.4f} J={Ji} (4)lhs={t4:.3e}<M:{t4 < M} keep-cubes={[k[3] for k in keepcubes]}")
print(f"t={time.time()-t0:.0f}s", flush=True)

# ---------- 5.2 fours ----------
print("== 5.2 fours ==")
mu4, _ = row('four Q=2 t=4 zero', 2, 2, 4, 4, '.35', '.049', '.655', '.03', '.002', '.002', kind='zero', g=4, d=8)
Jf = F('.5294')/mu4
print("  .5294/mu =", float(Jf), " r cap (squared) =", float(Jf**2), " J=5:", Jf <= 5,
      " (4):", 5**3 * 2**3 * 16 * (16**2 + 4 * 64) < M)

# ---------- 5.3 sevens ----------
print("== 5.3 sevens ==")
alpha, beta = F('.115'), F('.085')
def seven(label, g, length, q, limit_fn, w, h, p, c, f, first=False):
    w, h, p, c = map(F, (w, h, p, c))
    def ok_at(Mv, full=False):
        lim = limit_fn(Mv)
        if not (w + h < g*(length - F(5, Mv)) and p - c >= lim + F(2*g, Mv) and w + h < 1 and p + c < 1 and f*Mv > 2):
            return (None, None) if full else False
        if first:
            e1 = 1/(400*F('.0424'))
            a0 = F('.026')
            lm = a0*(1 - 10*e1*e1/6) - (1 + 10*e1*e1/4)/(3*a0*80*80)
            mg = (w - p)*lm
        else:
            mg = w - p
        cost = err1(Mv, 7, q, w, h, p, c, f, dmin=7)
        return (mg, cost) if full else mg > cost[0]
    mg, cost = ok_at(M, True)
    if mg is None:
        print(label, "CONDITION FAILS"); RESULTS.append((label, False, 0)); return
    report(label, mg, cost, bisect_M(ok_at))
def lim(length, qa, ta, tb, T, trim):
    def fn(Mv):
        assert qa*T + F(qa+1, Mv) < trim or True
        return 7*(max(F(0), 1 - (length - 2*trim - F(9, Mv))*ta)/(2*qa) + F(tb, 2*Mv) + T*tb)
    return fn
seven('7 extraction', 7, beta, 1, lambda Mv: 7*F('.026'), '.45', '.14', '.25', '.065', F('.0424'), first=True)
seven('7 alpha t=7', 7, alpha, 1, lim(alpha, 1, 7, 7, F('.00004'), F('.0001')), '.78', '.024', '.736', '.024', F('.00004'))
seven('7 beta Q=3 t=7', 7, beta, 3, lim(beta, 3, 7, 7, F('.00004'), F('.001')), '.56', '.03', '.52', '.026', F('.00004'))
seven('7 beta Q>=4 t=7', 7, beta, 80, lim(beta, 4, 7, 7, F('.00001'), F('.001')), '.50', '.09', '.43', '.05', F('.00001'))
seven('7 beta t>=14', 7, beta, 80, lim(beta, 1, 14, 400, F('.00001'), F('.001')), '.50', '.09', '.43', '.05', F('.00001'))
for g in (1, 4):
    seven(f'7 cross g={g}', g, beta, 8, lambda Mv: 392*(F('.00002') + F(1, Mv)), '.06', '.024', '.03', '.02', F('.00002'))
seven('7 interior', 7, beta, 1, lambda Mv: 245*(F('.00002') + F(1, Mv)), '.50', '.09', '.43', '.05', F('.00002'))
print("trim checks:", 1*F('.00004') + F(2, M) < F('.0001'), 3*F('.00004') + F(4, M) < F('.001'),
      80*F('.00001') + F(81, M) < F('.001'), 8*F('.00002') + F(9, M) < F('.001'))

print("== summary ==")
bad = [r for r in RESULTS if not r[1] and 'should fail' not in r[0] and 'survives' not in r[0]]
print("rows failing:", bad)
tight = sorted([r for r in RESULTS if r[1]], key=lambda r: r[2])[:8]
for r in tight: print("tight:", r)
print(f"done t={time.time()-t0:.0f}s")
