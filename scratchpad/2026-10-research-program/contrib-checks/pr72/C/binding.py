#!/usr/bin/env python3
"""Referee C, PR 72: rigorous (rational, directed-rounding) recomputation of the binding
inequalities of joint-cutoff (pass 1 at g=1, unit pass 2 at (Q,t)=(4,4), diagonal Q=1..3
incl. r=5, the (4,2,4) zero-mode test of section 5) and of unit-cutoff's diagonal at Q=1, r=5.
Own code from the formulas of XII15 sections 3-8 and joint-cutoff section 1.  Standard library only.
Every upper bound is rounded up, every lower bound down, at scale 10^-40 (integers)."""
from fractions import Fraction as F
from math import isqrt, gcd
import sys

SC = 10**40
def up(q):   # ceiling of q at scale SC, returned as Fraction
    q = F(q); return F(-((-q.numerator*SC)//q.denominator), SC)
def dn(q):
    q = F(q); return F((q.numerator*SC)//q.denominator, SC)

# ---- pi enclosure by Machin: pi = 16 atan(1/5) - 4 atan(1/239), alternating series
def atan_inv(k, terms):
    lo = hi = F(0); s = F(0)
    for i in range(terms):
        t = F(1, (2*i+1)*k**(2*i+1))
        s = s + t if i % 2 == 0 else s - t
    # alternating with decreasing terms: partial sums bracket the limit
    s2 = s + (F(1, (2*terms+1)*k**(2*terms+1)) if terms % 2 == 0 else -F(1, (2*terms+1)*k**(2*terms+1)))
    return min(s, s2), max(s, s2)
a5 = atan_inv(5, 30); a239 = atan_inv(239, 12)
PI_LO = dn(16*a5[0] - 4*a239[1]); PI_HI = up(16*a5[1] - 4*a239[0])
assert PI_LO < PI_HI and PI_HI - PI_LO < F(1, 10**35)

def sqrt_up(q):
    q = F(q); k = 10**30
    return F(isqrt(-((-q.numerator*k*k)//q.denominator)) + 1, k)
def sqrt_dn(q):
    q = F(q); k = 10**30
    return F(isqrt((q.numerator*k*k)//q.denominator), k)
def cbrt_up(q):  # upper bound of q^(1/3), q>0
    q = F(q); lo, hi = F(0), max(F(1), q)
    for _ in range(200):
        mid = (lo+hi)/2
        mid = up(mid)
        if mid**3 >= q: hi = mid
        else: lo = mid
        if hi - lo < F(1, 10**30): break
    return hi
def root4_up(q): return sqrt_up(sqrt_up(q))

def dist(y):  # distance to nearest integer, exact
    fl = y.numerator // y.denominator; fr = y - fl
    return min(fr, 1 - fr)
def sin_up(d):  # upper bound of sin(pi d), 0 <= d <= 1/2
    if d >= F(49, 100): return F(1)
    x = PI_HI*d
    return min(F(1), up(x - x**3/6 + x**5/120))

def trap_sums(a, beta, N=4096):
    """upper bounds for S0 = sum_{n!=0}|U^(n)| and S12 = sum_{n!=0} sqrt|n| |U^(n)| (both signs)"""
    a = F(a); beta = F(beta)
    s0 = F(0); s12 = F(0)
    den_c = dn(PI_LO**2*beta)
    for n in range(1, N+1):
        c = up(sin_up(dist(a*n))*sin_up(dist(beta*n))/(den_c*n*n))
        c = min(c, up(a))
        s0 += c; s12 += up(c*sqrt_up(n))
    S0 = up(2*s0 + 2/(den_c*N))
    S12 = up(2*s12 + 4/(den_c*sqrt_dn(N)))
    return S0, S12

def coef_up(a, beta, n):
    a = F(a); beta = F(beta)
    return min(up(a), up(sin_up(dist(a*n))*sin_up(dist(beta*n))/(dn(PI_LO**2*beta)*n*n)))

def cost(M, dplus, Qplus, f, w, h, p, c, mode="joint"):
    """upper bound of (1) of joint-cutoff (mode joint: min of the two entries) or of the plain
    XII15 estimate sqrt(Q)(d/m)^(1/4) B1 + sqrt(m)/T B0 (mode plain)."""
    u, H1 = trap_sums(w, h); v, K1 = trap_sums(p, c)
    w, p, c = F(w), F(p), F(c)
    B0 = up((w+u)*(1-p+v)); B1 = up(H1*(1-p+v) + (w+u)*K1)
    A = root4_up(F(dplus*Qplus**2)/M); Y = cbrt_up(F(dplus*Qplus**2)/M)
    tail = up(sqrt_up(M)*B0/(dn(f*M) - 1))
    first = up(A*B1)
    if mode == "plain":
        return up(first + tail), dict(u=u, H1=H1, v=v, K1=K1, B0=B0, B1=B1)
    a = up(2*p + 4*6/(dn(PI_LO**2*c)*100**2))
    z = up(2*sqrt_up(p/PI_LO) + 4*F(566, 100)/(dn(PI_LO**2*c)*1000))
    second = up(A*A*(H1*(1-p) + K1*w) + 10*Y*u*v + A*(a*H1 + z*u))
    return up(min(first, second) + tail), dict(u=u, H1=H1, v=v, K1=K1, B0=B0, B1=B1, first=first, second=second)

def fl(q, k=7): return f"{float(q):.{k}g}"

def main():
    M = F(10**14)
    out = []
    # ---------- pass 1, g = 1
    w, h, p, c = F('0.083999'), F('0.016'), F('0.047001'), F('0.012')
    a0, Q1 = F('0.035'), 60
    e1 = up(M/(300*(M/20 - 3)))
    lam = dn(a0*(1 - PI_HI**2*e1**2/6) - (1 + PI_HI**2*e1**2/4)/(3*a0*Q1**2))
    marg = dn((w - p)*lam)
    f1 = F(1, 20) - 2/M
    cst, d = cost(M, 1, 1, f1, w, h, p, c)
    out.append(("pass1 g=1 (joint)", marg, cst, d))
    # plateau / support checks
    assert w + h <= F(1, 10) - 5/M and p >= a0 + c + 2/M
    # ---------- unit pass 2 row (4,4)
    w, h, p, c, rho, nu = map(F, ('0.094', '0.0059', '0.082', '0.0054', '0.0005', '0.0008'))
    Q, t = 4, 4
    D = (1 - (F(1, 10) - 2*rho - 9/M)*t)/(2*Q) + F(t)/(2*M) + nu
    assert p - c >= D + 2/M and w + h < F(1, 10) - 5/M, (p-c, D)
    f = min(rho/Q, nu/t)
    cst, d = cost(M, 1, Q, f, w, h, p, c)
    out.append(("unit pass2 (4,4) (joint)", w - p, cst, d))
    print("plateau slack (4,4): p-c-D-2/M =", fl(p - c - D - 2/M))
    # ---------- diagonal, joint, Q = 1,2,3
    wd, hd, rho, nu = map(F, ('0.093999', '0.006', '0.0005', '0.002'))
    for Q, pp, cc, rlist in ((1, '0.493', '0.04', range(1, 12)), (2, '0.213', '0.01', range(1, 8)), (3, '0.13', '0.01', range(1, 6))):
        pp, cc = F(pp), F(cc); t = Q
        D = (1 - (F(1, 10) - 2*rho - 9/M)*t)/(2*Q) + F(t)/(2*M) + nu
        assert pp - cc >= D + 2/M and wd + hd < F(1, 10) - 5/M
        f = min(rho/Q, nu/t)
        zero = dn(wd*(1 - pp))
        Err, dd = cost(M, 1, Q, f, wd, hd, pp, cc)
        # line sums
        N = 4096
        aj = [None] + [up(2*coef_up(wd, hd, j)*coef_up(pp, cc, j)) for j in range(1, N+1)]
        sq = up(sum(up(aj[j]*sqrt_up(j)) for j in range(1, N+1)) + 4/(dn(PI_LO**2)*sqrt_dn(N)))
        mu = zero - Err
        cap = (sq/mu)**2
        print(f"diag Q={Q}: zero>={fl(zero)} Err(1)<={fl(Err)} sum sqrt(j)a_j<={fl(sq)} r<= {fl(cap)}  plateau slack {fl(pp-cc-D-2/M)}")
        tail = up(sqrt_up(M)*dd['B0']/(dn(f*M) - 1))
        for r in rlist:
            if r > cap: break
            s = F(0)
            for j in range(1, N+1):
                s += up(aj[j]*sqrt_up(F(gcd(j, r), r)))
            s = up(s + 2/(dn(PI_LO**2)*N))
            errp = up(Q*sqrt_up(F(r)/M)*dd['B1'] + tail)
            rhs = up(errp + s)
            verdict = "EXCLUDED" if zero > rhs else "left"
            print(f"   r={r}: rhs<={fl(rhs,8)} (Err'={fl(errp)}, line={fl(s,8)}) zero/rhs>={fl(zero/rhs,6)} {verdict}")
    # ---------- (4,2,4) zero mode, section 5 fours
    g = 4
    w, h, p, c, rho, nu = map(F, ('0.35', '0.049', '0.66', '0.035', '0.001', '0.001'))
    Q, t = 2, 4
    D = g*((1 - (F(1, 10) - 2*rho - 9/M)*t)/(2*Q) + F(t)/(2*M) + nu)
    assert p - c >= D + 2*g/M and w + h < g*(F(1, 10) - 5/M), (p - c, D)
    f = min(rho/Q, nu/t)
    cst, d = cost(M, 8, Q, f, w, h, p, c)
    zero = dn(w*(1 - p)); mu = zero - cst
    J = F(5294, 10000)/mu
    print(f"fours (4,2,4): zero={fl(zero)} cost<={fl(cst)} .5294/mu<={fl(J)} r<={fl(J*J)}; plateau slack {fl(p-c-D-2*g/M)}")
    # ---------- unit-cutoff diagonal at 10^16, Q=1, r=5
    M16 = F(10**16)
    Q, pp, cc = 1, F('0.493'), F('0.04')
    f = min(rho/Q, nu/Q) if False else min(F('0.0005')/Q, F('0.002')/Q)
    zero = dn(wd*(1 - pp))
    Err16, dd = cost(M16, 1, Q, f, wd, hd, pp, cc, mode="plain")
    aj = [None] + [up(2*coef_up(wd, hd, j)*coef_up(pp, cc, j)) for j in range(1, 4097)]
    for r in (4, 5):
        s = up(sum(up(aj[j]*sqrt_up(F(gcd(j, r), r))) for j in range(1, 4097)) + 2/(dn(PI_LO**2)*4096))
        errp = up(Q*sqrt_up(F(r)/M16)*dd['B1'] + sqrt_up(M16)*dd['B0']/(dn(f*M16) - 1))
        rhs = up(errp + s)
        print(f"unit-cutoff 1e16 Q=1 r={r}: zero>={fl(zero)} rhs<={fl(rhs,8)} zero/rhs>={fl(zero/rhs,6)} Err(1) plain<={fl(Err16)}")
    for name, m, cst, d in out:
        print(f"{name}: margin>={fl(m)} cost<={fl(cst)} ratio>={fl(m/cst,6)}  " +
              " ".join(f"{k}={fl(v,6)}" for k, v in d.items()))
    print("pi in", fl(PI_LO, 20), fl(PI_HI, 20))

if __name__ == "__main__":
    main()
