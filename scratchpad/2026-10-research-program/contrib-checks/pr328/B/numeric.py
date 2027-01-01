#!/usr/bin/env python3
# pr328 referee B: the chain from the sample mean of |A|^2 to S = 4 int_[1/2,3/4) E(t) dt on small trigonometric
# polynomials with complex rational coefficients, written from the definitions (not from any contributed script):
#   F(z) = sum_{|k|_inf <= D} a_k e(k.z);  A(t,z) = H^-1 sum_{h<H} F(z + h beta (2t, 3t^2));
#   Z_j = (R t_j^2, R t_j^3) mod 1;  t_j = (j+xi)/N, ceil(N/2 - xi) <= j < ceil(3N/4 - xi);
#   p_k(t) = H^-1 sum_h e(h beta (2 k1 t + 3 k2 t^2));  E(t) = sum |a_k|^2 |p_k(t)|^2;  S = sum |a_k|^2 4 int |p_k|^2.
#   cells: w = 1/(4M), cell(t) = floor((t-1/2)/w), centre c_s = 1/2 + (s+1/2) w, P_s = n_s/n.
#   cost(r) = 256 pi D H |beta| r.
# These small cases are OUTSIDE the record's large-scale hypotheses; they test conventions, normalisations and the
# generic finite inequalities (freeze, weights, unfreeze, comparison), not the record's bound.
# Arithmetic: Decimal at PREC digits (own e(x) by Taylor series); t, Z, centres exact Fractions reduced mod 1 first.
# Quadrature: composite Gauss-Legendre (own nodes by Newton in Decimal); error estimated by halving the subintervals.
import sys, random, decimal
from fractions import Fraction as Q
from decimal import Decimal as Dm

PREC = int(sys.argv[1]) if len(sys.argv) > 1 else 50
MODE = sys.argv[2] if len(sys.argv) > 2 else 'small'
decimal.getcontext().prec = PREC + 10
LIMIT_POINTS = 3_000_000
PI = None

def compute_pi():
    # Machin, in Decimal
    def atan_inv(x):
        x = Dm(x); x2 = x * x; term = 1 / x; s = term; k = 1; sign = -1
        eps = Dm(10) ** (-(PREC + 8))
        while abs(term) > eps:
            term = term / x2
            s += sign * term / (2 * k + 1); sign = -sign; k += 1
        return s
    return 16 * atan_inv(5) - 4 * atan_inv(239)

PI = compute_pi()
TWO_PI = 2 * PI
EPS = Dm(10) ** (-(PREC + 8))

def todec(q):
    return Dm(q.numerator) / Dm(q.denominator)

def e_frac(x):
    """e(x) for x a Fraction (reduced mod 1 exactly) or a Decimal; returns (cos, sin) in Decimal."""
    if isinstance(x, Q):
        x = x - (x.numerator // x.denominator)
        if x > Q(1, 2): x -= 1
        th = TWO_PI * todec(x)
    else:
        x = x - x.to_integral_value(rounding=decimal.ROUND_HALF_EVEN)
        th = TWO_PI * x
    # halve until small, then square back
    halvings = 0
    while abs(th) > Dm('0.05'):
        th /= 2; halvings += 1
    th2 = th * th
    c = Dm(1); s = th; tc = Dm(1); ts = th; n = 1
    while True:
        tc = -tc * th2 / ((2 * n - 1) * (2 * n)); ts = -ts * th2 / ((2 * n) * (2 * n + 1))
        c += tc; s += ts; n += 1
        if abs(tc) < EPS and abs(ts) < EPS: break
    for _ in range(halvings):
        c, s = c * c - s * s, 2 * s * c
    return (c, s)

def cmul(a, b): return (a[0] * b[0] - a[1] * b[1], a[0] * b[1] + a[1] * b[0])
def cadd(a, b): return (a[0] + b[0], a[1] + b[1])
def cabs2(a): return a[0] * a[0] + a[1] * a[1]
def cpow_table(base, lo, hi):
    # base^k for k in [lo, hi], base on the unit circle (conjugate for negative powers)
    tab = {0: (Dm(1), Dm(0))}
    cur = (Dm(1), Dm(0))
    for k in range(1, max(abs(lo), abs(hi)) + 1):
        cur = cmul(cur, base); tab[k] = cur; tab[-k] = (cur[0], -cur[1])
    return tab

class Poly:
    def __init__(self, D, coeffs):  # coeffs: dict (k1,k2) -> (Fraction re, Fraction im)
        self.D = D
        self.a = {k: (todec(v[0]), todec(v[1])) for k, v in coeffs.items()}
        self.aq = coeffs
    def value(self, z1, z2):  # exact Fractions
        T1 = cpow_table(e_frac(z1), -self.D, self.D); T2 = cpow_table(e_frac(z2), -self.D, self.D)
        s = (Dm(0), Dm(0))
        for (k1, k2), ak in self.a.items():
            s = cadd(s, cmul(ak, cmul(T1[k1], T2[k2])))
        return s

def A_direct(F, H, beta, t, z1, z2):
    # the translation average, by its definition
    s = (Dm(0), Dm(0))
    for h in range(H):
        s = cadd(s, F.value(z1 + h * beta * 2 * t, z2 + h * beta * 3 * t * t))
    return (s[0] / H, s[1] / H)

def pulse_abs2(H, beta, t, k):
    s = (Dm(0), Dm(0)); base = e_frac(beta * (2 * k[0] * t + 3 * k[1] * t * t)); cur = (Dm(1), Dm(0))
    for h in range(H):
        s = cadd(s, cur); cur = cmul(cur, base)
    return cabs2(s) / (H * H)

def E_of(F, H, beta, t):
    return sum((cabs2(ak) * pulse_abs2(H, beta, t, k) for k, ak in F.a.items()), Dm(0))

_GL = {}
def gl_nodes(n):
    if n in _GL: return _GL[n]
    import math
    nodes = []
    for i in range(1, n + 1):
        x = Dm(math.cos(math.pi * (i - 0.25) / (n + 0.5)))
        for _ in range(100):
            p0, p1 = Dm(1), x
            for k in range(2, n + 1):
                p0, p1 = p1, ((2 * k - 1) * x * p1 - (k - 1) * p0) / k
            dp = n * (x * p1 - p0) / (x * x - 1)
            dx = p1 / dp; x -= dx
            if abs(dx) < EPS: break
        p0, p1 = Dm(1), x
        for k in range(2, n + 1):
            p0, p1 = p1, ((2 * k - 1) * x * p1 - (k - 1) * p0) / k
        dp = n * (x * p1 - p0) / (x * x - 1)
        nodes.append((x, 2 / ((1 - x * x) * dp * dp)))
    _GL[n] = nodes
    return nodes

def integrate(f, lo, hi, sub, n=12):
    # f takes a Decimal t; composite Gauss-Legendre
    nodes = gl_nodes(n); tot = Dm(0)
    lo = todec(lo); hi = todec(hi); h = (hi - lo) / sub
    for s in range(sub):
        a = lo + s * h; mid = a + h / 2
        for x, wt in nodes:
            tot += wt * f(mid + x * h / 2) * h / 2
    return tot

def S_of(F, H, beta, sub):
    bd = todec(beta) if isinstance(beta, Q) else beta
    def pa(k):
        def g(t):
            base = e_frac(bd * (2 * k[0] * t + 3 * k[1] * t * t))
            s = (Dm(0), Dm(0)); cur = (Dm(1), Dm(0))
            for h in range(H):
                s = cadd(s, cur); cur = cmul(cur, base)
            return cabs2(s) / (H * H)
        return g
    return sum(cabs2(ak) * 4 * integrate(pa(k), Q(1, 2), Q(3, 4), sub) for k, ak in F.a.items())

def window(xi, N, x, w):
    lo = N * x - xi; hi = N * (x + w) - xi
    cl = lambda q: -((-q.numerator) // q.denominator)
    return range(cl(lo), cl(hi))

def chain(F, H, beta, N, xi, M, R, sub=16):
    w = Q(1, 4 * M)
    W = window(xi, N, Q(1, 2), Q(1, 4)); n = len(W)
    assert n > 0
    D = F.D
    cost = lambda r: 256 * PI * D * H * abs(todec(beta)) * todec(r)
    raw = Dm(0); obs_c = Dm(0); obs_l = Dm(0)
    counts = [0] * M
    for j in W:
        t = (j + xi) / N
        s = (t - Q(1, 2)) / w; s = s.numerator // s.denominator
        counts[s] += 1
        c = Q(1, 2) + s * w + w / 2; l = Q(1, 2) + s * w
        z1 = R * t * t; z2 = R * t ** 3
        raw += cabs2(A_direct(F, H, beta, t, z1, z2))
        obs_c += cabs2(A_direct(F, H, beta, c, z1, z2))
        obs_l += cabs2(A_direct(F, H, beta, l, z1, z2))
    raw /= n; obs_c /= n; obs_l /= n
    Ec = [E_of(F, H, beta, Q(1, 2) + s * w + w / 2) for s in range(M)]
    El = [E_of(F, H, beta, Q(1, 2) + s * w) for s in range(M)]
    P = [Dm(c) / n for c in counts]
    tgt_c = sum(P[s] * Ec[s] for s in range(M)); eq_c = sum(Ec) / M
    tgt_l = sum(P[s] * El[s] for s in range(M)); eq_l = sum(El) / M
    S = S_of(F, H, beta, sub); S2 = S_of(F, H, beta, 2 * sub)
    Nw = todec(N * w)
    return dict(n=n, counts=counts, raw=raw, obs_c=obs_c, tgt_c=tgt_c, eq_c=eq_c, obs_l=obs_l, tgt_l=tgt_l,
                eq_l=eq_l, S=S, quad_err=abs(S - S2), cost_w=cost(w), cost_half=cost(w / 2),
                wts=Dm(16) / Nw, delta=abs(obs_c - tgt_c), Ec=Ec)

def rand_poly(rnd, D, dense=True):
    co = {}
    for k1 in range(-D, D + 1):
        for k2 in range(-D, D + 1):
            if dense or rnd.random() < 0.5:
                co[(k1, k2)] = (Q(rnd.randint(-9, 9)), Q(rnd.randint(-9, 9)))
    if not co or all(v == (0, 0) for v in co.values()):  # fix of the first run: never an empty or zero polynomial
        co[(0, 0)] = (Q(1), Q(0))
    tot = sum(abs(v[0]) + abs(v[1]) for v in co.values())
    co = {k: (v[0] * 2 / tot, v[1] * 2 / tot) for k, v in co.items()}  # sum |a_k| <= 2: Small, and Regular with 4 pi D
    return Poly(D, co)

def spatial_mean(F, H, beta, t, q):
    # the grid mean of |A(t, .)|^2 over the q^2 nodes (equals E(t) for q > 2D by C4.89)
    s = Dm(0)
    for u in range(q):
        for v in range(q):
            s += cabs2(A_direct(F, H, beta, t, Q(u, q), Q(v, q)))
    return s / (q * q)

def main():
    rnd = random.Random(32800 + PREC)
    tol = Dm(10) ** (-(PREC - 5))
    fails = dict(freeze=0, weights=0, unfreeze=0, comparison=0, diag_le4=0, grid_mean=0)
    worst = dict(freeze=Dm(0), weights=Dm(0), unfreeze=Dm(0), comparison=Dm(0))
    mut = dict(four_dropped=0, left_freeze_half=0, left_unfreeze_half=0, equal_vs_actual_nonzero=0,
               left_total_over_512=0)
    max_quad = Dm(0); ncase = 0; unequal = 0; hits = 0
    if MODE == 'small':
        configs = []
        for M in (1, 2, 3, 5):
            for (N, xi) in ((Q(24), Q(0)), (Q(28), Q(1, 3)), (Q(8 * M), Q(0)), (Q(8 * M) + Q(1, 7), Q(2, 5)),
                            (Q(40 * M + 3, 3), Q(-7, 11)), (Q(97), Q(1, 2))):
                if N * Q(1, 4 * M) < 2: continue
                for D in (0, 1, 2):
                    for H in (1, 2, 3):
                        for beta in (Q(0), Q(1, 7), Q(-3, 10), Q(1)):
                            configs.append((M, N, xi, D, H, beta))
        rnd.shuffle(configs); configs = configs[:160]
    else:  # 'large': conventions at larger N (Nw large) and the factor-four mutant
        configs = []
        for M in (2, 4):
            for N in (Q(4000), Q(12001, 3)):
                for D in (1, 2):
                    for H in (1, 2, 3):
                        for beta in (Q(0), Q(1, 50), Q(-1, 3)):
                            configs.append((M, N, Q(1, 3), D, H, beta))
    npts = 0
    for (M, N, xi, D, H, beta) in configs:
        F = rand_poly(rnd, D, dense=(ncase % 2 == 0))
        R = Q(rnd.choice([11, 37, 101, 997]), rnd.choice([1, 3])) if MODE == 'small' else Q(2003, 7)
        if R > N: R = N
        npts += len(window(xi, N, Q(1, 2), Q(1, 4)))
        if npts > LIMIT_POINTS: print('size limit'); break
        r = chain(F, H, beta, N, xi, M, R, sub=8 if MODE == 'small' else 16)
        ncase += 1
        if len(set(r['counts'])) > 1: unequal += 1
        max_quad = max(max_quad, r['quad_err'])
        # the four inequalities
        checks = dict(freeze=(abs(r['raw'] - r['obs_c']), r['cost_half']),
                      weights=(abs(r['tgt_c'] - r['eq_c']), r['wts']),
                      unfreeze=(abs(r['eq_c'] - r['S']), r['cost_half'] + r['quad_err']),
                      comparison=(abs(r['raw'] - r['S']), r['cost_w'] + r['delta'] + r['wts'] + r['quad_err']))
        for k, (lhs, rhs) in checks.items():
            if lhs > rhs + tol: fails[k] += 1
            if rhs > Dm(10) ** (-(PREC - 10)): worst[k] = max(worst[k], lhs / rhs)  # ratios only where rhs is above rounding level
        if max(r['Ec']) > 4 + tol: fails['diag_le4'] += 1
        # mutants
        if abs(r['raw'] - r['S'] / 4) > r['cost_w'] + r['delta'] + r['wts']: mut['four_dropped'] += 1
        if abs(r['raw'] - r['obs_l']) > r['cost_half'] + tol: mut['left_freeze_half'] += 1
        if abs(r['eq_l'] - r['S']) > r['cost_half'] + r['quad_err'] + tol: mut['left_unfreeze_half'] += 1
        if abs(r['tgt_c'] - r['eq_c']) > tol: mut['equal_vs_actual_nonzero'] += 1
        if MODE == 'large':
            print('M=%d N=%s D=%d H=%d beta=%s n=%d | raw %.8f  S %.8f  raw-S %+.2e  rel %.2e | S/4 off by %.3f | '
                  'delta %.2e 16/(Nw) %.2e cost(w) %.2e | quad err %.1e' % (
                      M, N, D, H, beta, r['n'], r['raw'], r['S'], r['raw'] - r['S'],
                      abs(r['raw'] - r['S']) / r['S'] if r['S'] else 0, abs(r['raw'] - r['S'] / 4),
                      r['delta'], r['wts'], r['cost_w'], r['quad_err']))
    # E(t) against the spatial grid mean at q = 2D+1 (the integrand of S is the spatial mean of |A|^2)
    gm_fail = 0; gm_alias = 0
    if MODE == 'small':
        for trial in range(12):
            D = trial % 3; H = 1 + trial % 3; beta = Q(trial - 5, 9); t = Q(11 + trial, 20)
            F = rand_poly(rnd, D)
            e = E_of(F, H, beta, t)
            if abs(spatial_mean(F, H, beta, t, 2 * D + 1) - e) > tol: gm_fail += 1
        # alias at q = 2D: modes (+-2,0)... here D=1: modes (1,0),(-1,0) with unit coefficients, H=1
        F = Poly(1, {(1, 0): (Q(1), Q(0)), (-1, 0): (Q(1), Q(0))})
        print('alias control q=2D: grid mean %.6f vs E %.6f (q=2D+1: %.6f)' % (
            spatial_mean(F, 1, Q(0), Q(5, 8), 2), E_of(F, 1, Q(0), Q(5, 8)), spatial_mean(F, 1, Q(0), Q(5, 8), 3)))
    print('pr328 B numeric.py  mode=%s  precision %d digits  cases %d  sample points %d  cases with unequal counts %d'
          % (MODE, PREC, ncase, npts, unequal))
    print('largest quadrature halving difference %.2e' % max_quad)
    print('failures', fails, ' E(t) vs spatial grid mean failures', gm_fail)
    print('largest lhs/rhs', {k: '%.4f' % v for k, v in worst.items()})
    print('mutants (number of cases where the mutant inequality FAILS):', mut)

if __name__ == '__main__':
    main()
