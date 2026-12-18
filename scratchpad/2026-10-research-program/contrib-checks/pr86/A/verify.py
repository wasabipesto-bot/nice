"""PR 86 referee A: independent directed recomputation of PROOF.md section 3 (first pass)
and section 4 (grid over (g,Q,t)), written from the text, not from check.py.

Arithmetic: rationals (fractions.Fraction) and integers only.  Sine values are enclosed by
Taylor polynomials evaluated in fixed point with directed rounding, with pi enclosed by
[PI_LO, PI_HI] (verified here by Machin's formula).  Every quantity that is charged as a
cost is an UPPER bound, every margin a LOWER bound.  Decisions in the grid are made on
integers at scale SC after rounding in the safe direction.

usage: python3 verify.py first M        (first-pass lines at threshold M, with lower/upper enclosures)
       python3 verify.py grid M [g...]  (the grid)
"""
import sys
from fractions import Fraction as Fr
from math import isqrt, gcd
from functools import lru_cache

SS = 10**30          # fixed-point scale of coefficients
SC = 10**30          # scale of decisions
J = 4096             # coefficient cut
KL = 64              # line sums: multiples and coordinates up to 64

# ---------- pi ----------
def machin(digits):
    S = 10**(digits+10)
    def at(n):  # arctan(1/n)*S, floor per term; error <= number of terms
        tot, k, p = 0, 0, S//n
        while p:
            term = p//(2*k+1)
            tot += term if k % 2 == 0 else -term
            k += 1
            p //= n*n
        return tot, k
    a5, k5 = at(5); a239, k239 = at(239)
    val = 16*a5 - 4*a239
    err = 16*(k5+2) + 4*(k239+2)
    return Fr(val-err, S), Fr(val+err, S)
PI_LO = Fr(31415926535897932384626433832795028841971, 10**40)
PI_HI = PI_LO + Fr(1, 10**40)
_l, _h = machin(45)
assert _l < PI_HI and _h > PI_LO and _l > PI_LO - Fr(1, 10**40) and _h < PI_HI + Fr(1, 10**40)
# Bracket check: true pi in [_l,_h]; need PI_LO <= pi <= PI_HI.  _h-_l is tiny; require containment.
assert PI_LO <= _l and _h <= PI_HI, "pi bracket"

def ceil_div(a, b):
    return -((-a)//b)

def fceil(x, s=SC):
    return ceil_div(x.numerator*s, x.denominator)

def ffloor(x, s=SC):
    return (x.numerator*s)//x.denominator

def iroot_floor(n, k):
    if n < 2:
        return n
    x = 1 << ((n.bit_length()+k-1)//k)   # x^k >= n
    while True:
        y = ((k-1)*x + n//x**(k-1))//k
        if y >= x:
            break
        x = y
    assert x**k <= n < (x+1)**k
    return x

def root_up(x, k, s=SS):
    """upper bound for x^(1/k), x >= 0 rational"""
    n = fceil(x, s**k)
    r = iroot_floor(n, k)
    if r**k < n:
        r += 1
    return Fr(r, s)

def root_dn(x, k, s=SS):
    n = ffloor(x, s**k)
    return Fr(iroot_floor(n, k), s)

# ---------- |sin(pi y)| enclosures ----------
PIH_N, PIH_D = PI_HI.numerator, PI_HI.denominator
PIL_N, PIL_D = PI_LO.numerator, PI_LO.denominator
HALF_PI_LO = (PIL_N*SS)//(2*PIL_D)

def _taylor(x, upper):
    # x: integer at scale SS, 0 <= x <= ~1.6*SS.  Alternating series with decreasing terms.
    # upper=True: stop after a positive term (terms through x^25/25!), round positive up, negative down.
    tot = 0
    tu = x  # term magnitude (directed)
    n = 1
    k = 0
    last = 25 if upper else 27   # 25: k=12 (positive); 27: k=13 (negative)
    while True:
        tot += tu if k % 2 == 0 else -tu
        if n >= last:
            break
        pos_next = ((k+1) % 2 == 0)
        num = tu*x*x
        den = SS*SS*(n+1)*(n+2)
        # want next term rounded up if it is added in the upper bound, down if subtracted (and vice versa)
        if pos_next == upper:
            tu = ceil_div(num, den)
        else:
            tu = num//den
        n += 2
        k += 1
    return tot

@lru_cache(maxsize=None)
def sin_up(r, den):
    r %= den
    r = min(r, den-r)
    if r == 0:
        return 0
    x = ceil_div(PIH_N*r*SS, PIH_D*den)
    if x >= HALF_PI_LO:
        return SS
    return min(SS, _taylor(x, True))

@lru_cache(maxsize=None)
def sin_dn(r, den):
    r %= den
    r = min(r, den-r)
    if r == 0:
        return 0
    x = (PIL_N*r*SS)//(PIL_D*den)   # <= pi*y <= pi/2
    return max(0, _taylor(x, False))

# self-test of sine enclosures against float (sanity only, not part of the proof)
import math as _m
for _r, _d in [(1, 7), (3, 10), (1, 2), (12345, 1000000), (499999, 1000000), (1, 3)]:
    _v = abs(_m.sin(_m.pi*_r/_d))
    assert sin_dn(_r, _d)/SS <= _v + 1e-15 and sin_up(_r, _d)/SS >= _v - 1e-15, (_r, _d)

# ---------- trapezoid coefficients ----------
@lru_cache(maxsize=None)
def coef(a, b, upper=True):
    """|U^(j)| = |sin(pi a j) sin(pi b j)|/(pi^2 b j^2), j=0..J, integers at scale SS (j=0 unused)."""
    an, ad = a.numerator, a.denominator
    bn, bd = b.numerator, b.denominator
    out = [0]
    if upper:
        # 1/(pi^2 b) <= PIL_D^2 bd / (PIL_N^2 bn)
        cn, cd = PIL_D*PIL_D*bd, PIL_N*PIL_N*bn
        for j in range(1, J+1):
            s = sin_up(an*j, ad)*sin_up(bn*j, bd)
            out.append(ceil_div(s*cn, SS*cd*j*j))
    else:
        cn, cd = PIH_D*PIH_D*bd, PIH_N*PIH_N*bn
        for j in range(1, J+1):
            s = sin_dn(an*j, ad)*sin_dn(bn*j, bd)
            out.append((s*cn)//(SS*cd*j*j))
    return out

SQ_UP = [0]+[isqrt(j*SS*SS)+1 for j in range(1, J+1)]
SQ_DN = [0]+[isqrt(j*SS*SS) for j in range(1, J+1)]
R4_UP = {}
R4_DN = {}
for _j in range(1, J+1):
    R4_UP[_j] = [0]+[isqrt(isqrt((i*i+_j*_j)*SS**4))+1 for i in range(1, 41)]
    R4_DN[_j] = [0]+[isqrt(isqrt((i*i+_j*_j)*SS**4)) for i in range(1, 41)]

@lru_cache(maxsize=None)
def sums(a, b, upper=True):
    """u = sum_{j!=0}|c_j|, H = sum sqrt|j| |c_j| (both signs) with tails (upper) or without (lower)."""
    x = coef(a, b, upper)
    if upper:
        s0 = sum(x[1:]); s1 = sum(x[j]*SQ_UP[j] for j in range(1, J+1))
        u = Fr(2*s0, SS) + Fr(2, 1)/(PI_LO**2*b*J)
        H = Fr(2*s1, SS*SS) + Fr(4, 1)/(PI_LO**2*b*64)   # sqrt(J)=64
    else:
        s0 = sum(x[1:]); s1 = sum(x[j]*SQ_DN[j] for j in range(1, J+1))
        u = Fr(2*s0, SS); H = Fr(2*s1, SS*SS)
    return u, H

@lru_cache(maxsize=None)
def rankparts(w, h, p, c, upper=True):
    """C, b0, b1, b2 of section 1 (upper bounds with tails, or lower bounds without)."""
    x = coef(w, h, upper)
    y = coef(p, c, upper)
    R4 = R4_UP if upper else R4_DN
    SQ = SQ_UP if upper else SQ_DN
    Csum = 0
    for j in range(1, J+1):
        r4 = R4[j]
        mx = max(y[i]*r4[i] for i in range(1, 41))
        Csum += x[j]*mx
    C = Fr(2*Csum, SS**3)
    if upper:
        C += min(p, 1-p)*(1+Fr(1600, J*J))*Fr(4, 1)/(PI_LO**2*h*64)
    T0 = None
    b0 = b1 = 0
    i0 = 40
    while i0+80 <= J:
        blk = range(i0+1, i0+81)
        b0 += max(y[l] for l in blk)
        b1 += max(y[l]*SQ[l] for l in blk)
        i0 += 80
    T0 = i0
    assert T0 == 4040
    b0 = Fr(b0, SS); b1 = Fr(b1, SS*SS)
    if upper:
        b0 += (1+Fr(T0, 80))/(PI_LO**2*c*T0*T0)
        b1 += (1+Fr(2*T0, 80))/(PI_LO**2*c*T0*isqrt(T0))
    b2 = Fr(max(y[1:41]), SS)
    return C, b0, b1, b2

@lru_cache(maxsize=None)
def linesums(w, h, p, c):
    """upper bounds for S(L,N) = 2 sum_k sqrt(k) x_{kN} y_{kL}, coprime 1<=L,N<=64, sorted decreasing;
    plus the bound for max(L,N) >= 65."""
    x = coef(w, h, True); y = coef(p, c, True)
    tailc = Fr(4, 5)/(PI_LO**4*h*c*32768)
    vals = []
    for L in range(1, KL+1):
        for N in range(1, KL+1):
            if gcd(L, N) != 1:
                continue
            s = 0
            for k in range(1, KL+1):
                s += SQ_UP[k]*x[k*N]*y[k*L]
            S = Fr(2*s, SS**3) + tailc/(L*N)**2
            vals.append((fceil(S), L, N))
    vals.sort(reverse=True)
    big = Fr(10, 3)/(PI_LO**3*min(h, c)*65*65)
    return fceil(big), vals

# ---------- the bounds of section 1 ----------
UP = {1: 1, 3: 3, 4: 8, 7: 7, 8: 8, 9: 27}
STEP = {1: 1, 3: 3, 4: 2, 7: 7, 8: 8, 9: 3}

@lru_cache(maxsize=None)
def aroots(g, B, M):
    a = Fr(UP[g]*B*B, M)
    A1 = root_up(a, 4)
    sqa = root_up(a, 2)
    V3 = root_up(a*a*80**3/4, 6)
    V4 = min(V3, root_up(a**3*80**6/27, 8))
    sqM = root_up(Fr(M, max(g, B)), 2)
    return a, sqa, A1, V3, V4, sqM

@lru_cache(maxsize=None)
def zparts(z, upper=True):
    w, h, p, c = z
    u, H = sums(w, h, upper)
    v, K = sums(p, c, upper)
    C, b0, b1, b2 = rankparts(w, h, p, c, upper)
    return u, H, v, K, C, b0, b1, b2

def price(g, B, z, f, M, upper=True):
    """returns (common, rank, slope) as Fractions; upper bounds (upper=True) or lower bounds of the
    same formulas (upper=False: lower coefficient sums without tails, lower roots)."""
    w, h, p, c = z
    assert fM_ok(f, M)
    assert w+h < g*(Fr(1, 10)-Fr(5, M)) and h <= w and c <= p and p+c < 1
    u, H, v, K, C, b0, b1, b2 = zparts(z, upper)
    if upper:
        a, sqa, A1, V3, V4, sqM = aroots(g, B, M)
    else:
        a = Fr(UP[g]*B*B, M)
        sqa = root_dn(a, 2); A1 = root_dn(a, 4)
        V3 = root_dn(a*a*80**3/4, 6); V4 = min(V3, root_dn(a**3*80**6/27, 8))
        sqM = root_dn(Fr(M, max(g, B)), 2)
    mass = (w+u)*(1-p+v)
    common = sqa*(H*(1-p)+K*w) + sqM*mass/(f*M-1)
    rank = 2*A1*(C+2*(b0*H+b1*u)) + V4*u*v + (V3-V4)*u*(b2+2*b0)
    slope = sqa*(H*v+u*K)
    return common, rank, slope

def fM_ok(f, M):
    return f*M > 2

def lam_first(g, z, M):
    """Lemma F(ii) lower bound with Q1 = 40, delta = 150/m, T >= m/20-3; pi upper."""
    p, c = z[2], z[3]
    a0 = (p-c)/g - Fr(1, 10**6)
    assert 0 < a0 <= Fr(1, 2) and p-c > g*(a0+Fr(2, M))
    assert M % 20 == 0
    e1 = Fr(M, 150*(M//20-3))
    lam = a0*(1-PI_HI**2*e1**2/6) - (1+PI_HI**2*e1**2/4)/(3*a0*1600)
    assert lam > 0
    return lam

def Dsq_of(cap):
    return max(r*max(L, N) for (L, N), r in cap.items())

def mixed_up(rank, slope, cap):
    if cap is None:
        return rank
    return min(rank, slope*root_up(Fr(Dsq_of(cap)), 2))

def force(g, B, z, f, M, lam, cap, iters=6):
    w, h, p, c = z
    common, rank, slope = price(g, B, z, f, M)
    for _ in range(iters):
        mu = w*(1-p)*lam - common - mixed_up(rank, slope, cap)
        if mu <= 0:
            break
        mui = ffloor(mu)
        big, vals = linesums(*z)
        if mui <= big:
            break
        new = {}
        for val, L, N in vals:
            r = (val*val)//(mui*mui)
            if r == 0:
                break
            if cap is not None:
                r = min(r, cap.get((L, N), 0))
            if r:
                new[(L, N)] = r
        if not new:
            return {}
        if new == cap:
            return new
        cap = new
    return cap

# ---------- first pass (section 3) ----------
FIRSTZ = {1: ('.08499', '.015'), 3: ('.25499', '.045'), 4: ('.33999', '.06'),
          7: ('.55', '.14'), 8: ('.60', '.19'), 9: ('.666', '.23')}

def first(g, M, verbose=True):
    f = Fr(1, 20) - Fr(2, M)
    z1 = (Fr(FIRSTZ[g][0]), Fr(FIRSTZ[g][1]), Fr(1, 2), Fr('.04'))
    lam1 = lam_first(g, z1, M)
    cm, rk, sl = price(g, 1, z1, f, M)
    mu0 = z1[0]*(1-z1[2])*lam1 - cm - rk
    cap = force(g, 1, z1, f, M, lam1, None)
    z2 = tuple(g*Fr(s) for s in ('.084999', '.015', '.05', '.01'))
    lam2 = lam_first(g, z2, M)
    margin = (z2[0]-z2[2])*lam2
    cm2, rk2, sl2 = price(g, 1, z2, f, M)
    if cap:
        D2 = Dsq_of(cap)
        cost = cm2 + min(rk2, sl2*root_up(Fr(D2), 2))
    elif cap is None:
        D2 = None
        cost = cm2 + rk2
    else:
        D2 = None
        cost = Fr(0)   # empty cap: contradiction already in the first run
    rankonly = cm2 + rk2
    # lower enclosure of the same cost formula with the same D2 (how much slack the rounding leaves)
    cl, rl, sll = price(g, 1, z2, f, M, upper=False)
    cost_lo = cl + min(rl, sll*root_dn(Fr(D2), 2)) if D2 else None
    # pi-lower margin (upper enclosure of the margin)
    p, c = z2[2], z2[3]
    a0 = (p-c)/g - Fr(1, 10**6)
    e1 = Fr(M, 150*(M//20-3))
    lam2u = a0*(1-PI_LO**2*e1**2/6) - (1+PI_LO**2*e1**2/4)/(3*a0*1600)
    margin_hi = (z2[0]-z2[2])*lam2u
    if verbose:
        print('first g=%d M=%d mu0>=%.9f D2=%s margin in [%.9f,%.9f] cost in [%s,%.9f] rankonly<=%.9f holds=%s caplen=%s'
              % (g, M, float(mu0), D2, float(margin), float(margin_hi),
                 '%.9f' % float(cost_lo) if cost_lo is not None else None, float(cost),
                 float(rankonly), margin > cost, len(cap) if cap else cap), flush=True)
    return margin > cost, margin, cost, cap

# ---------- grid (section 4) ----------
KEEP = {(3, 1, 3), (4, 1, 2), (4, 1, 4), (4, 2, 4), (7, 1, 7), (8, 1, 8),
        (9, 1, 3), (9, 1, 6), (9, 2, 3), (9, 2, 6), (9, 3, 3)}

def window(g, q, t, z, M):
    w, h, p, c = z
    a0 = (p-c)/g - Fr(1, 10**6)
    f = min(Fr('.049999')/q, a0/t, (a0-(1-Fr('.099999')*t)/(2*q))/(2*t))
    if f*M <= 2:
        return None
    rho = q*f; nu = t*f
    alpha = Fr(1, 10) - 2*rho - Fr(9, M)
    br = max(Fr(0), 1-alpha*t)/(2*q) + Fr(t, 2*M) + nu
    ok = alpha > 0 and g*br + Fr(2*g, M) < p-c and p+c < 1 and w+h < g*(Fr(1, 10)-Fr(5, M))
    if not ok:
        return 'bad'
    return f

TESTP = [('.25', '.12'), ('.5', '.16'), ('.5', '.06'), ('.68', '.10'), ('.80', '.07'), ('.90', '.04'),
         ('.17', '.065'), ('.35', '.16'), ('.5', '.24'), ('.125', '.055')]

def tests(g):
    for H0 in ('.02', '.03', '.015'):
        H0 = Fr(H0)
        for P_, C_ in TESTP:
            yield (g*(Fr('.099999')-H0), g*H0, Fr(P_), Fr(C_))

STATS = {'proj_ratio': [], 'diag': [], 'bad': 0}

def solve(g, q, t, M):
    if (g, q, t) in KEEP:
        return 'class'
    B = gcd(q, t)
    cap = None
    for z in tests(g):
        f = window(g, q, t, z, M)
        if f is None:
            continue
        if f == 'bad':
            STATS['bad'] += 1
            continue
        cap = force(g, B, z, f, M, Fr(1), cap)
        if cap is None:
            continue
        if not cap:
            return 'line'
        cap = {(L, N): r for (L, N), r in cap.items()
               if L**3*t*t == N**3*g*q*q or UP[g]*B*B*g*g*r*(L**3*t*t+N**3*g*q*q) >= M}
        if not cap:
            return 'eliminate'
        if g == 1 and t == q and set(cap) == {(1, 1)}:
            r = cap[(1, 1)]
            if 2*r*q**4 < M and 2048*((r*q*q)**2+2)**2 <= M:
                STATS['diag'].append((q, r, r*q*q))
                return 'unit'
    for p0, c0 in (('.04', '.01'), ('.05', '.01'), ('.08', '.005')):
        z = tuple(g*Fr(s) for s in ('.084999', '.015', p0, c0))
        f = window(g, q, t, z, M)
        if f is None or f == 'bad':
            continue
        common, rank, slope = price(g, B, z, f, M)
        margin = z[0]-z[2]
        cost = common + mixed_up(rank, slope, cap)
        if margin > cost:
            STATS['proj_ratio'].append((cost/margin, g, q, t, p0))
            return 'project'
    return 'open'

if __name__ == '__main__':
    mode = sys.argv[1]
    M = int(sys.argv[2])
    if mode == 'first':
        for g in UP:
            first(g, M)
    elif mode == 'grid':
        gs = [int(s) for s in sys.argv[3:]] or list(UP)
        from collections import Counter
        allopen = []
        for g in gs:
            cnt = Counter()
            for q in range(1, 41):
                for t in range(STEP[g], 151, STEP[g]):
                    o = solve(g, q, t, M)
                    cnt[o] += 1
                    if o == 'open':
                        allopen.append((g, q, t))
            print('grid g=%d M=%d total=%d %s' % (g, M, sum(cnt.values()), dict(cnt)), flush=True)
        print('open:', allopen)
        print('diag:', sorted(set(STATS['diag'])))
        pr = sorted(STATS['proj_ratio'], reverse=True)[:8]
        print('tightest projection closures (cost/margin, g,Q,t,p0):', [(float(a), b, c, d, e) for a, b, c, d, e in pr])
        print('window asserts failing (skipped):', STATS['bad'])
