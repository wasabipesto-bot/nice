# Referee A, PR 102 §§1-4: own exact recomputation of the 199 rows of choices.txt.
# Integer fixed point at scale 2^128 with directed rounding; pi bracketed by Machin;
# |sin| by alternating Taylor partial sums at the rounded argument (sin increasing on [0, pi/2]).
# Mode 'up': every cost an upper bound (mu a rigorous LOWER bound).
# Mode 'dn': sums truncated and rounded down, tails dropped (mu an UPPER bound for the same expression,
#            used only to give the interval).
import sys
from fractions import Fraction as Fr
from math import gcd, isqrt, lcm
from functools import lru_cache

M = 16_000_000
SC = 1 << 128
NIDX = 4096
I = 32

def cdiv(a, b):  # ceil(a/b), b > 0
    return -((-a)//b)

# ---------- pi ----------
def atan_inv(n, terms):
    return sum(Fr((-1)**i, (2*i+1)*n**(2*i+1)) for i in range(terms))
# Machin: pi = 16 atan(1/5) - 4 atan(1/239); alternating partial sums bracket each arctan
lo5, hi5 = atan_inv(5, 40), atan_inv(5, 41)      # 40 terms ends on negative -> lower? check order
lo5, hi5 = min(lo5, hi5), max(lo5, hi5)
lo239, hi239 = sorted([atan_inv(239, 20), atan_inv(239, 21)])
PI_LO_F = 16*lo5 - 4*hi239
PI_HI_F = 16*hi5 - 4*lo239
assert PI_LO_F < PI_HI_F and PI_HI_F - PI_LO_F < Fr(1, 10**50)
PI_LO = (PI_LO_F*SC).numerator // (PI_LO_F*SC).denominator
PI_HI = cdiv((PI_HI_F*SC).numerator, (PI_HI_F*SC).denominator)

# ---------- |sin(pi*num/den)| bounds, scale SC ----------
def sin_pi(num, den, up):
    r = num % den
    r = min(r, den - r)
    if r == 0:
        return 0
    if 2*r == den:
        return SC
    if up:
        y = cdiv(r*PI_HI, den)
    else:
        y = (r*PI_LO)//den
    if up and y*2 >= PI_LO:   # argument may exceed pi/2: |sin| <= 1
        return SC
    y2u = cdiv(y*y, SC); y2d = (y*y)//SC
    tu = y; td = y          # magnitude of y^n/n!, rounded up / down
    s = y
    n = 1
    while n < 61:
        tu = cdiv(tu*y2u, SC*(n+1)*(n+2)); td = (td*y2d)//(SC*(n+1)*(n+2))
        n += 2
        if n % 4 == 3:
            s -= td if up else tu
        else:
            s += tu if up else td
    # stop: n = 61 (n%4==1, positive term last) -> upper; for lower bound end on negative term
    if not up:
        tu = cdiv(tu*y2u, SC*(n+1)*(n+2)); s -= tu
    return min(max(s, 0), SC)

@lru_cache(None)
def coefs(w, h, up):
    """trapezoid weights x_j, j=0..NIDX, x_j=|sin(pi w j) sin(pi h j)|/(pi^2 h j^2), scaled by SC"""
    wn, wd = w.numerator, w.denominator
    hn, hd = h.numerator, h.denominator
    out = [0]*(NIDX+1)
    out[0] = (w.numerator*SC)//w.denominator
    for j in range(1, NIDX+1):
        a = sin_pi(wn*j, wd, up); b = sin_pi(hn*j, hd, up)
        if up:
            out[j] = cdiv(a*b*SC*hd, PI_LO*PI_LO*hn*j*j)
        else:
            out[j] = (a*b*SC*hd)//(PI_HI*PI_HI*hn*j*j)
    return out

def F(n):  # scaled integer -> Fraction
    return Fr(n, SC)

def sqrt_up(q):   # q Fraction >= 0 -> Fraction upper bound of sqrt
    n = cdiv(q.numerator*SC*SC, q.denominator)
    r = isqrt(n)
    if r*r < n: r += 1
    return Fr(r, SC)
def sqrt_dn(q):
    return Fr(isqrt((q.numerator*SC*SC)//q.denominator), SC)
def iroot_floor(n, k):
    if n < 2: return n
    x = 1 << ((n.bit_length() + k - 1)//k)
    while True:
        y = ((k-1)*x + n//x**(k-1))//k
        if y >= x: break
        x = y
    while x**k > n: x -= 1
    while (x+1)**k <= n: x += 1
    return x
def root_up(q, k):
    n = cdiv(q.numerator*SC**k, q.denominator)
    r = iroot_floor(n, k)
    if r**k < n: r += 1
    return Fr(r, SC)
def isq_up(n):   # ceil sqrt of integer
    r = isqrt(n); return r if r*r == n else r+1
def sqI(q, up):  # scaled-int sqrt bound of Fraction q at scale SC
    if up: return isq_up(cdiv(q.numerator*SC*SC, q.denominator))
    return isqrt((q.numerator*SC*SC)//q.denominator)
def log2_lo(q, bits=48):
    a = q.numerator.bit_length() - q.denominator.bit_length()
    while Fr(2)**a > q: a -= 1
    while Fr(2)**(a+1) <= q: a += 1
    P = 256
    y = (q*SC if False else q)
    y = (q / Fr(2)**a)
    Y = (y.numerator << P)//y.denominator
    res = 0
    for i in range(bits):
        Y = (Y*Y) >> P
        res <<= 1
        if Y >= (2 << P):
            res |= 1; Y >>= 1
    return a + Fr(res, 1 << bits)
def log2_hi(q, bits=48):
    a = q.numerator.bit_length() - q.denominator.bit_length()
    while Fr(2)**a > q: a -= 1
    while Fr(2)**(a+1) <= q: a += 1
    P = 256
    y = q / Fr(2)**a
    Y = cdiv(y.numerator << P, y.denominator)
    res = 0
    for i in range(bits):
        Y = cdiv(Y*Y, 1 << P)
        res <<= 1
        if Y >= (2 << P):
            res |= 1; Y = cdiv(Y, 2)
    return a + Fr(res + 1, 1 << bits)

PI_LO_Fr = Fr(PI_LO, SC); PI_HI_Fr = Fr(PI_HI, SC)

ROOTU = [0] + [isq_up(j*SC*SC) for j in range(1, NIDX+1)]   # ceil(SC sqrt j)
ROOTD = [0] + [isqrt(j*SC*SC) for j in range(1, NIDX+1)]

@lru_cache(None)
def sums(w, h, up):
    x = coefs(w, h, up)
    C = 1/(PI_LO_Fr**2*h) if up else Fr(0)
    s1 = 2*F(sum(x[1:])) + (2*C/NIDX)                       # sum over j != 0
    R = ROOTU if up else ROOTD
    hs = 2*Fr(sum(x[j]*R[j] for j in range(1, NIDX+1)), SC*SC) + 4*C/64
    return s1, hs

@lru_cache(None)
def blocks(w, h, up):
    """beyond I, both signs: U' (sum of block maxima of x), H' (block maxima of sqrt(j) x), u' (mass)"""
    x = coefs(w, h, up)
    C = 1/(PI_LO_Fr**2*h) if up else Fr(0)
    R = ROOTU if up else ROOTD
    U = 0; H = 0
    for st in range(I+1, NIDX+1, I):
        U += max(x[st:st+I])
        H += max(x[j]*R[j] for j in range(st, st+I))
    assert (NIDX - I) % I == 0
    Up = 2*F(U) + 2*C*(1 + Fr(NIDX, I))/NIDX**2
    Hp = 2*Fr(H, SC*SC) + 2*C*(1 + Fr(2*NIDX, I))/(NIDX*64)
    up_ = 2*F(sum(x[I+1:])) + 2*C/NIDX
    return Up, Hp, up_

def primes_upto(n):
    fl = [1]*(n+1); ps = []
    for p in range(2, n+1):
        if fl[p]:
            ps.append(p)
            for q in range(p*p, n+1, p): fl[q] = 0
    return ps

PP = [(q, p) for p in primes_upto(2*I*I) if p != 5 for q in [p**a for a in range(1, 20) if p**a <= 2*I*I]]
PRIM = [(L, N) for L in range(1, I+1) for N in range(1, I+1) if gcd(L, N) == 1]

def window(g, Q, t, p, c):
    a = (1 - p - c)/g - Fr(1, 100000)
    f = min(Fr(49999, 1000000)/Q, a/t, (a - (1 - Fr(99999, 1000000)*t)/(2*Q))/(2*t))
    alpha = Fr(1, 10) - 2*Q*f - Fr(9, M)
    lhs = g*(max(Fr(0), 1 - alpha*t)/(2*Q) + Fr(t, 2*M) + t*f) + Fr(2*g, M)
    ok = f*M > 2 and alpha > 0 and lhs < 1 - p - c
    return f, alpha, (1 - p - c) - lhs, ok

def budget(g, d, Q, t, prm, up):
    w = g*Fr(prm[0], 10000); p = Fr(prm[1], 10000); c = Fr(prm[2], 10000)
    h = g*Fr(99999, 1000000) - w
    conds = [h > 0, h <= w, 0 < c <= p, w + h < g*(Fr(1, 10) - Fr(5, M)), w + h < 1, p + c < 1]
    f, alpha, wmargin, wok = window(g, Q, t, p, c)
    B = gcd(Q, t); em = lcm(d, B); ep = gcd(d*B*B, g*Q*t)
    assert ep % em == 0
    Z0 = Fr(M, ep)
    T = f*M - 1
    S = sqrt_up(Fr(M, em))/T if up else sqrt_dn(Fr(M, em))/T
    b0 = 1/(4*sqrt_dn(T)) if up else 1/(4*sqrt_up(T))
    s = S - b0
    conds += [s > 0, 2*I*I < Z0, wok]
    U1, Hx = sums(w, h, up); V1, Ky = sums(p, c, up)
    base = S*((w + U1)*(p + V1) - w*p)
    x = coefs(w, h, up); y = coefs(p, c, up)
    # axis
    sI = (s.numerator*SC)//s.denominator if up else cdiv(s.numerator*SC, s.denominator)
    zq = Fr(ep, M)
    ax1 = 0; ax2 = 0
    for j in range(1, NIDX+1):
        a = sqI(zq*j, up) - sI
        if a > 0:
            ax1 += a*x[j]; ax2 += a*y[j]
    ax = Fr(ax1, SC*SC)*p + Fr(ax2, SC*SC)*w
    ax *= 2
    if up:
        ax += 4*(p/(PI_LO_Fr**2*h) + w/(PI_LO_Fr**2*c))*sqrt_up(1/Z0)/64
    # tail outside the mixed box
    if up:
        A1 = root_up(1/Z0, 4)
        third = root_up(Fr(I**3, 4)/Z0**2, 6)
        tl = 0
        for (Up, Hp, upp, mom, mass) in [(*blocks(w, h, up), Ky, V1), (*blocks(p, c, up), Hx, U1)]:
            tl += 2*A1*(Up*mom + Hp*mass) + third*upp*mass
    else:
        tl = 0
    # joint over the mixed box
    R = ROOTU if up else ROOTD
    alpk = [0] + [sqI(zq*k, up) for k in range(1, I+1)]
    low = 0; slopes = {}
    for (L, N) in PRIM:
        cq = Fr(L*L + N*N)/Z0
        cP = root_up(cq, 4) if up else root_up(cq, 4) - Fr(1, SC)
        cPn = cP.numerator * (SC // cP.denominator)          # scaled int
        Bp = 0; Ep = 0
        for k in range(1, I//max(L, N) + 1):
            wt = 2*x[k*N]*y[k*L]
            Bp += wt*max(0, alpk[k] - sI)
            v = (R[k]*cPn + SC - 1)//SC if up else (R[k]*cPn)//SC
            Ep += wt*max(0, v - sI)
        UP = (log2_lo if up else log2_hi)(Z0*(L*L + N*N))/2
        sl = Fr(Ep - Bp, SC**3)/UP
        slopes[L, N] = cdiv(sl.numerator*SC, sl.denominator) if up else (sl.numerator*SC)//sl.denominator
        low += 2*Fr(Bp, SC**3)
    big = max(slopes.values())
    lg = {}
    H = []
    for q, pr in PP:
        cls = {}
        for (L, N), C in slopes.items():
            if L % pr and N % pr:
                u1 = (-L*pow(N, -1, q)) % q; u2 = (L*pow(N, -1, q)) % q
                cls[u1] = cls.get(u1, 0) + C
                cls[u2] = cls.get(u2, 0) + C
        Hq = max(cls.values()) if cls else 0
        H.append((Hq, pr))
    lZ0 = (log2_hi if up else log2_lo)(Z0)
    lp = {pr: (log2_hi if up else log2_lo)(Fr(pr)) for _, pr in H}
    def bill(th):
        return Fr(th, SC)*lZ0 + sum(Fr(Hq - th, SC)*lp[pr] for Hq, pr in H if Hq > th)
    cands = [big] + [Hq for Hq, _ in H if Hq > big]
    jt = low + min(bill(th) for th in cands)
    mu = w*p - base - ax - tl - jt
    return dict(mu=mu, w=w, h=h, p=p, c=c, ep=ep, em=em, s=s, S=S, f=f, x=x, y=y, U1=U1, V1=V1,
                conds=conds, wmargin=wmargin, parts=(base, ax, tl, jt))

def line_series(bd):
    w, h, p, c, x, y = bd['w'], bd['h'], bd['p'], bd['c'], bd['x'], bd['y']
    tail0 = 4/(5*PI_LO_Fr**4*h*c*64**2*8)
    out = {}
    for (L, N) in PRIM:
        out[L, N] = Fr(sum(2*x[k*N]*y[k*L]*ROOTU[k] for k in range(1, 65)), SC**3) + tail0/(L*N)**2
    outside = 10/(3*PI_LO_Fr**3*min(h, c)*(I + 1)**2)
    return outside, out

def second(g, d, Q, t, prm, L, N, r):
    bd = budget(g, d, Q, t, prm, True)
    w, h, p, c, x, y, s, ep = bd['w'], bd['h'], bd['p'], bd['c'], bd['x'], bd['y'], bd['s'], bd['ep']
    base = bd['parts'][0]
    sh = s/2
    shI = (sh.numerator*SC)//sh.denominator
    def one(wt, a, sm):
        z = ep*r*a
        tot = 0
        for j in range(1, NIDX+1):
            v = sqI(Fr(z*j, M), True) - shI
            if v > 0: tot += wt[j]*v
        return 2*Fr(tot, SC*SC) + 4*sqrt_up(Fr(z, M))/(64*PI_LO_Fr**2*sm)
    cost = base + one(x, L, h)*(p + bd['V1']) + one(y, N, c)*(w + bd['U1'])
    ab = 2*sum(F(x[k*N])*F(y[k*L])*sqrt_up(Fr(gcd(k, r), r)) for k in range(1, 65))
    ab += 2/(3*PI_LO_Fr**4*h*c*64**3*(L*N)**2)
    proj = w - (1 - p)*cdiv(((w + h)*N).numerator, ((w + h)*N).denominator)/Fr(N)
    return max(w*p - ab, proj) - cost, (w*p - ab, proj, cost)

def dec(q, down=True):
    n = q*10**9
    v = n.numerator//n.denominator if down else cdiv(n.numerator, n.denominator)
    return ('-' if v < 0 else '') + '%d.%09d' % divmod(abs(v), 10**9)
def conv(o):
    if isinstance(o, Fr): return dec(o)
    if isinstance(o, dict): return {k: conv(v) for k, v in o.items()}
    if isinstance(o, (tuple, list)): return type(o)(conv(v) for v in o)
    return o

def run(rows, out):
    for row in rows:
        g, d, Q, t = row[:4]; prm = row[4:]
        bu = budget(g, d, Q, t, prm, True)
        bdn = budget(g, d, Q, t, prm, False)
        mu = bu['mu']
        res = dict(row=row, mu_lo=mu, mu_hi=dec(bdn['mu'], False), parts=bu['parts'], conds=all(bu['conds']), wmargin=bu['wmargin'])
        if mu > 0:
            outside, ser = line_series(bu)
            res['outside_ok'] = mu > outside
            res['outside_margin'] = mu - outside
            rem = {}
            for (L, N), v in ser.items():
                r0 = int((v/mu)**2)
                if r0 >= 1:
                    val = L**3*t*t + g*N**3*Q*Q
                    if L**3*t*t == g*N**3*Q*Q or bu['ep']*r0*val >= M:
                        rem[L, N] = r0
            res['remain'] = rem
            AG = {(3,1,9):(930,4900,800),(4,3,6):(830,5100,400),(4,4,8):(830,5100,1200),(4,6,12):(830,8900,300)}
            sec = {}
            for (L, N), r0 in rem.items():
                val = L**3*t*t + g*N**3*Q*Q
                sec[L, N, 'plus_sign_excluded'] = bu['ep']*r0*val < M
                if (g, Q, t) in AG and L**3*t*t == g*N**3*Q*Q:
                    for r in range(1, r0 + 1):
                        mg, det = second(g, d, Q, t, AG[g, Q, t], L, N, r)
                        sec[L, N, r] = (mg, det)
            res['second'] = sec
        print(repr(conv(res)), file=out, flush=True)

if __name__ == '__main__':
    rows = [tuple(map(int, l.split())) for l in open(sys.argv[1]) if l.strip()]
    lo_, hi_ = int(sys.argv[2]), int(sys.argv[3])
    with open(sys.argv[4], 'w') as out:
        run(rows[lo_:hi_], out)
