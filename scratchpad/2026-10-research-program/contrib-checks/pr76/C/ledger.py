#!/usr/bin/env python3
"""Referee C (third reading), PR 76: rigorous recomputation at M = 9e12 of the binding lines of divisor-ranks:
formula (1) (rank estimate, own implementation from the derivation in PROOF.md section 1, re-derived by me),
pass 1 g = 1, unit (Q,t) = (4,4), the unit diagonal Q = 1..3 (gcd-weighted line + reduced off-line bound),
(4;2;16) zero mode of section 5.2, the seven-row beta line Q >= 4 of section 5.3 (d- = d+ = 7).
Rationals; every upper bound rounded up, lower bound down, at 1e-40; pi by Machin brackets. Stdlib only."""
from fractions import Fraction as F
from math import isqrt, gcd
SC = 10**40
def up(q): q = F(q); return F(-((-q.numerator*SC)//q.denominator), SC)
def dn(q): q = F(q); return F((q.numerator*SC)//q.denominator, SC)
def atan_inv(k, terms):
    s = F(0)
    for i in range(terms):
        t = F(1, (2*i+1)*k**(2*i+1)); s = s + t if i % 2 == 0 else s - t
    t = F(1, (2*terms+1)*k**(2*terms+1)); s2 = s + t if terms % 2 == 0 else s - t
    return min(s, s2), max(s, s2)
a5 = atan_inv(5, 30); a239 = atan_inv(239, 12)
PI_LO = dn(16*a5[0]-4*a239[1]); PI_HI = up(16*a5[1]-4*a239[0])
assert PI_HI - PI_LO < F(1, 10**35)
K = 10**30
def sqrt_up(q): q = F(q); return F(isqrt(-((-q.numerator*K*K)//q.denominator))+1, K)
def sqrt_dn(q): q = F(q); return F(isqrt((q.numerator*K*K)//q.denominator), K)
def root_up(q, k):  # q^(1/k) upper, bisection
    q = F(q); lo, hi = F(0), max(F(1), q)
    while hi - lo > F(1, 10**28):
        mid = up((lo+hi)/2)
        if mid**k >= q: hi = mid
        else: lo = mid
    return hi
def root4_int_up(s):  # (s)^(1/4) upper for integer s
    return F(isqrt(isqrt(s*10**80))+2, 10**20)
def dist(y):
    fl = y.numerator//y.denominator; fr = y-fl; return min(fr, 1-fr)
def sin_up(d):
    if d >= F(49, 100): return F(1)
    x = PI_HI*d; return min(F(1), up(x - x**3/6 + x**5/120))
N = 4096
def coefs(a, beta):
    a, beta = F(a), F(beta); den = dn(PI_LO**2*beta)
    return [None] + [min(up(a), up(sin_up(dist(a*n))*sin_up(dist(beta*n))/(den*n*n))) for n in range(1, N+1)], den
def sums(cf, den):
    s0 = sum(cf[1:]); s12 = sum(up(cf[n]*sqrt_up(n)) for n in range(1, N+1))
    return up(2*s0 + 2/(den*N)), up(2*s12 + 4/(den*sqrt_dn(N)))

def err1(M, dm, dp, Qp, f, w, h, p, c, L=80):
    w, h, p, c = map(F, (w, h, p, c))
    xc, xden = coefs(w, h); yc, yden = coefs(p, c)
    u, u1 = sums(xc, xden); v, v1 = sums(yc, yden)
    B = up((w+u)*(1-p+v))
    a = up(F(dp*Qp*Qp)/M)
    A = root_up(a, 4)
    V = root_up(a*a*L**3/4, 6)
    U = min(V, root_up(a**3*F(L)**6/27, 8))
    # central block 1 <= |l| <= 40 (diameter 80); C = sum_n x_n max_central y_l (l^2+n^2)^(1/4)
    b2 = max(yc[1:41])
    Cs = F(0)
    for n in range(1, N+1):
        mx = max(up(yc[l]*root4_int_up(l*l+n*n)) for l in range(1, 41))
        Cs += up(xc[n]*mx)
    # tail n > N: (l^2+n^2)^(1/4) <= sqrt(n)(1+40^2/N^2); sum_{n>N} sqrt(n) x_n <= 2/(pi^2 h sqrt N) per sign
    Ctail = up(b2*(1+F(1600, N*N))*2/(xden*sqrt_dn(N)))
    C = up(2*(Cs + Ctail))
    # outer blocks 40+80i < l <= 120+80i
    b0 = F(0); b1 = F(0); i = 0
    while 120+80*i <= N:
        lo, hi = 41+80*i, 120+80*i
        b0 += max(yc[lo:hi+1]); b1 += max(up(yc[l]*sqrt_up(l)) for l in range(lo, hi+1)); i += 1
    t0 = 41+80*i   # remaining blocks: y_l <= 1/(pi^2 c l^2), sqrt(l) y_l <= 1/(pi^2 c l^1.5)
    b0 += up(F(1, t0*t0)*(1+F(t0, 80*1))/yden)
    b1 += up(1/(sqrt_dn(t0)**3)*(1+F(t0, 80)*2)/yden)
    first = up(A*A*(u1*(1-p)+v1*w))
    tail = up(sqrt_up(M/dm)*B/(dn(f*M)-1))
    third = up(2*A*(C+2*(b0*u1+b1*u)))
    fourth = up(U*u*v + (V-U)*u*(b2+2*b0))
    tot = up(first+tail+third+fourth)
    return tot, dict(u=u, u1=u1, v=v, v1=v1, B=B, A=A, V=V, U=U, C=C, b0=b0, b1=b1, b2=b2,
                     first=first, tail=tail, third=third, fourth=fourth, B1=up(u1*(1-p+v)+(w+u)*v1), xc=xc, yc=yc)
def fl(q, k=7): return f"{float(q):.{k}g}"
def main():
    M = F(9*10**12)
    # pass 1, g = 1
    w, h, p, c = map(F, ('0.084999', '0.015', '0.044001', '0.009')); a0, Q1, kap = F('0.035'), 60, 300
    assert w+h < F(1, 10)-5/M and p-c > a0+2/M
    e1 = up(M/(kap*(M/20-3)))
    lam = dn(a0*(1-PI_HI**2*e1**2/6) - (1+PI_HI**2*e1**2/4)/(3*a0*Q1**2))
    marg = dn((w-p)*lam); f = F(1, 20)-2/M
    cst, d = err1(M, 1, 1, 1, f, w, h, p, c)
    print(f"pass1 g=1: margin>={fl(marg)} cost<={fl(cst)} ratio>={fl(marg/cst)}  " + " ".join(f"{k}={fl(d[k])}" for k in ('first','tail','third','fourth','A','V','U','C','b0','b1','b2')))
    # unit (4,4)
    w, h, p, c, rho, nu = map(F, ('0.095999', '0.004', '0.082801', '0.003', '0.0024', '0.0024')); Q = t = 4
    D = (1-(F(1, 10)-2*rho-9/M)*t)/(2*Q) + F(t)/(2*M) + nu
    print("(4,4) plateau slack p-c-D-2/M =", fl(p-c-D-2/M, 10), " w+h slack", fl(F(1,10)-5/M-w-h))
    cst, d = err1(M, 1, 1, Q, min(rho/Q, nu/t), w, h, p, c)
    print(f"unit (4,4): margin {fl(w-p)} cost<={fl(cst)} ratio>={fl((w-p)/cst)}")
    # diagonal
    wd, hd, rho, nu = map(F, ('0.093999', '0.006', '0.0014', '0.0015'))
    for Q, pp, cc in ((1, '0.493', '0.04'), (2, '0.213', '0.01'), (3, '0.13', '0.01')):
        pp, cc = F(pp), F(cc); t = Q
        D = (1-(F(1, 10)-2*rho-9/M)*t)/(2*Q) + F(t)/(2*M) + nu
        slack = pp-cc-D-2/M
        f = min(rho/Q, nu/t)
        zero = dn(wd*(1-pp))
        Err, d = err1(M, 1, 1, Q, f, wd, hd, pp, cc)
        xc, yc = d['xc'], d['yc']
        aj = [None] + [up(2*xc[j]*yc[j]) for j in range(1, N+1)]
        sq = up(sum(up(aj[j]*sqrt_up(j)) for j in range(1, N+1)) + 4/(dn(PI_LO**2)*sqrt_dn(N)))
        mu = zero-Err; cap = (sq/mu)**2
        print(f"diag Q={Q}: plateau slack {fl(slack)} zero>={fl(zero)} Err(1)<={fl(Err)} r<={fl(cap)}")
        tail = up(sqrt_up(M)*d['B']/(dn(f*M)-1))
        for r in range(1, int(cap)+1):
            s = up(sum(up(aj[j]*sqrt_up(F(gcd(j, r), r))) for j in range(1, N+1)) + 2/(dn(PI_LO**2)*N))
            errp = up(Q*sqrt_up(F(r)/M)*d['B1'] + tail)
            rhs = up(errp+s)
            print(f"   r={r}: zero/rhs>={fl(zero/rhs,7)} {'EXCLUDED' if zero > rhs else 'left'}")
    # (4;2;16) section 5.2, g = 4 (d+ = 8), Q = 2, t = 4
    g = 4
    w, h, p, c, rho, nu = map(F, ('0.35', '0.049', '0.655', '0.03', '0.002', '0.002')); Q, t = 2, 4
    D = g*((1-(F(1, 10)-2*rho-9/M)*t)/(2*Q) + F(t)/(2*M) + nu)
    print("fours plateau slack", fl(p-c-D-2*g/M), " w+h slack", fl(g*(F(1,10)-5/M)-w-h))
    cst, d = err1(M, 1, 8, Q, min(rho/Q, nu/t), w, h, p, c)
    zero = dn(w*(1-p)); mu = zero-cst
    print(f"fours (4,2,4): zero={fl(zero)} cost<={fl(cst)} .5294/mu<={fl(F(5294,10000)/mu)} r<={fl((F(5294,10000)/mu)**2)}")
    # beta row Q >= 4 (and t >= 14) of section 5.3: d- = d+ = 7, Q+ = 80, f = .00001
    w, h, p, c = map(F, ('0.50', '0.09', '0.43', '0.05'))
    for Mx in (M, F(7*2**41)):
        cst, d = err1(Mx, 7, 7, 80, F(1, 100000), w, h, p, c)
        print(f"sevens beta Q>=4 at M={float(Mx):.4g}: margin {fl(w-p)} cost<={fl(cst)} ratio>={fl((w-p)/cst)}")
main()
