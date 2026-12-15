# referee C: own recomputation of the class lists of Proposition A (Computation T), from the formulas of PROOF §3.
import math, sys
from math import gcd, pi, sin, sqrt
B = 20; alpha = 0.07
def F(t):
    t = abs(t); return (2 - t + sin(pi*t)/pi)/4 if t <= 2 else 0.0
def sinc(u): return 1.0 if u == 0 else sin(pi*u)/(pi*u)
def kap(z): return 1.0 if z == 0 else (pi*z/sin(pi*z))**2
def Ebar(m, d):
    b = m + 1; t = (alpha*m - 6)/2
    return (sqrt(m/d)/t)*(2*b/t - 0.5) + 3*pi**2/(4*b**3)
def lists(M0):
    m0 = 3*M0; b0 = m0 + 1; t0 = (alpha*m0 - 6)/2
    wb = {j: 2*F(j/3) + 5/(3*b0) for j in range(1, 6)}
    # 3 | x
    E3 = Ebar(m0, 3); cut3 = 0.5 - E3
    out3 = []; worst3 = None
    tmax = int(B/(1.5*alpha - 3/M0)) + 1
    for q in range(1, 6):
        for t in range(1, tmax + 1):
            if gcd(q, t) != 1: continue
            S = 0.0
            for j in range(1, 6):
                if j % q == 0:
                    i = j//q
                    S += wb[j]*min(1.0, (sinc(1.5*alpha*i*t)**2 + 3*pi*i*t/M0)*kap(i*t/M0))
                else:
                    S += wb[j]/(4*B*B)
            if S >= cut3: out3.append((q, t, round(S, 4)))
            elif worst3 is None or S > worst3[2]: worst3 = (q, t, S)
    S3e = sum(wb[j] for j in range(1, 6))/(4*B*B)
    # 3 !| x
    E1 = Ebar(m0, 1); cut1 = 0.5 - E1
    pr = {1: (1, 3), 2: (2, 3), 3: (1, 1), 4: (4, 3), 5: (5, 3)}
    out1 = []; worst1 = None
    taumax = int(3*B/(0.5*alpha - 3/m0)) + 1
    for q in (1, 2, 4, 5):
        for tau in range(1, taumax + 1):
            if gcd(q, tau) != 1 or tau % 3 == 0: continue
            S = 0.0
            for j in range(1, 6):
                p, r = pr[j]
                extra = (r - 1)*r*r/t0**2
                if p % q == 0:
                    i = p//q
                    z = i*tau/(m0*r)
                    S += wb[j]*r**-0.5*(min(1.0, (sinc(0.5*alpha*i*tau/r)**2 + 3*pi*i*tau/(m0*r))*kap(z)) + extra)
                else:
                    S += wb[j]*r**-0.5*(1/(4*B*B) + extra)
            if S >= cut1: out1.append((q, tau))
            elif worst1 is None or S > worst1[2]: worst1 = (q, tau, S)
    S1e = sum(wb[j]*pr[j][1]**-0.5*(1/(4*B*B) + (pr[j][1]-1)*pr[j][1]**2/t0**2) for j in range(1, 6))
    return E3, E1, out3, out1, S3e, S1e, cut3, cut1, worst3, worst1
if __name__ == '__main__':
    for M0 in (3700000, 7875024, 44184955):
        E3, E1, o3, o1, S3e, S1e, c3, c1, w3, w1 = lists(M0)
        print('M0', M0, 'Ebar3 %.4f Ebar1 %.4f  S3e %.6f S1e %.6f' % (E3, E1, S3e, S1e))
        print('  3|x:', o3, ' best unlisted', w3, 'cut', c3)
        cnt = {}
        for q, t in o1: cnt.setdefault(q, []).append(t)
        for q in cnt: print('  3!|x q0=%d: %d values, max %d' % (q, len(cnt[q]), max(cnt[q])))
        print('  best unlisted 3!|x', w1, 'cut', c1)
        if M0 == 3700000:
            with open(sys.argv[1], 'w') as f:
                for q, t in o1: f.write('%d %d\n' % (q, t))
        if M0 == 44184955: print('  q0=1:', cnt[1], '\n  q0=2:', cnt.get(2))
