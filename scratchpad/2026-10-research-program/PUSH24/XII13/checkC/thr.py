# referee C: own recomputation of the thresholds (star) of Theorem A3 and (star_1) of Theorem A1 from the text of PROOF §5, §6.
from math import sin, pi, sqrt
def sinc(u): return 1.0 if u == 0 else sin(pi*u)/(pi*u)
def epsS(M, a2, l3, R, N):
    # a2 = T2/M leading coefficient, l3 = T3/M leading coefficient (x2: T3 ~ l3*M/2 given as l3/2 below)
    corr = (1 - (pi*(R+1)/M)**2/6)**-2
    t2 = a2 - 2/M; t3 = l3/2 - 4/M
    s = 0.0
    for r in range(1, R+1):
        Fr = (sinc(r*l3/2)**2 + 4*pi*r/M)*corr
        den = (t2*pi*N*(1 - (pi*N/M)**2/6))**2
        s += 2*Fr*min(1.0, 1/den)
    s += (1 - t2)/(t2*t3**2*pi**2*(R+1)**2)*corr
    return s
def starA3(M, q, t, beta, R, N):
    Dinf = 9*beta*t/q; ginf = 3/q - Dinf; eg = 3*t*(6+2*q)/(q*M)
    l = min(0.5, (1 - (ginf + eg)/2)/2, Dinf - eg)
    e = epsS(M, 1.5*beta, l, R, N)
    lhs = (l/(6*t) - 1/M)*(1.5*beta - 2/M)*(l/2 - 4/M)*(1 - e)
    return lhs/((1 + 8/sqrt(M))/sqrt(M)), l, e
def starA1(M, tau, alpha=0.07, R=60, N=100):
    m0 = 3*M; Dt = alpha*tau - 7*tau/m0; gt = 1 - Dt
    lam = min(Dt, (1 - max(0, gt)/2)/2); l3 = 1 - lam - max(0, gt)/2
    e = epsS(M, alpha/2, l3, R, N)
    lhs = (lam/(2*tau) - 1/M)*(alpha/2 - 2/M)*(l3/2 - 4/M)*(1 - e)
    return lhs/((1 + 8/sqrt(M))/sqrt(M)), lam, l3, e
def least(f, lo, hi):
    while hi - lo > 1:
        mid = (lo + hi)//2
        if f(mid) > 1: hi = mid
        else: lo = mid
    return hi
A3 = [((2,1),.07,100,100,6881197),((2,3),.07,60,60,6653517),((2,5),.07,30,80,3997157),((3,1),.07,80,80,5973352),
      ((3,2),.07,40,60,2616412),((3,4),.07,40,60,4920412),((1,2),.13,40,60,973380),((1,3),.13,20,60,421380),
      ((1,4),.13,20,80,877040),((1,5),.13,20,100,1570300),((1,6),.13,20,100,1834300)]
for (q,t),beta,R,N,MI in A3:
    Mi = q*q*(N-1)**3 + 3*R**3*t*t + 1
    MA = least(lambda M: starA3(M,q,t,beta,R,N)[0], 1000, 10**10)
    r, l, e = starA3(max(MA, Mi), q, t, beta, R, N)
    print('A3 (%d;%d) beta %.2f  M_I %d (text %d)  least M with (*) %d  => M_A %d  ell %.7f epsS %.5f' % (q,t,beta,Mi,MI,MA,max(MA,Mi),l,e))
for tau in (1,2,4,5,7,8,10):
    M1 = least(lambda M: starA1(M,tau)[0], 1000, 10**10)
    r, lam, l3, e = starA1(M1, tau)
    print('A1 tau %d: M_A1 %d  lam %.4f lam3 %.4f epsS %.4f' % (tau, M1, lam, l3, e))
