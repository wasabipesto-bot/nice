# Independent recomputation of Computation T (XII-9 Prop A), referee C.
import math, sys
from fractions import Fraction as Fr
from math import gcd, pi, sin, sqrt
alpha = 0.0885
M0 = int(sys.argv[1]) if len(sys.argv) > 1 else 10**6
B = 20
b0 = 9*M0 + 1
def F(t):
    t = abs(t)
    return (2 - t + sin(pi*t)/pi)/4 if t <= 2 else 0.0
def sinc2(u):
    if u == 0: return 1.0
    return (sin(pi*u)/(pi*u))**2
def kap(z):
    if z == 0: return 1.0
    return (pi*z/sin(pi*z))**2
wb = {j: 2*F(j/9) + 17/(9*b0) for j in range(1, 18)}
print("sum 2F(j/9) =", sum(2*F(j/9) for j in range(1, 18)))
m0 = 9*M0
t0 = (alpha*m0 - 6)/2
def Ebar(d, m):
    t = (alpha*m - 6)/2; b = m + 1
    return (sqrt(m/d)/t)*(2*b/t - 0.5) + 3*pi**2/(4*b**3)
E9, E1 = Ebar(9, m0), Ebar(1, m0)
th9, th1 = 0.5 - E9, 0.5 - E1
print("Ebar9 %.6f Ebar1 %.6f thresholds %.6f %.6f" % (E9, E1, th9, th1))
rp = {}
for j in range(1, 18):
    f = Fr(j, 9); rp[j] = (f.numerator, f.denominator)
S9e = sum(wb[j] for j in range(1, 18))/(4*B*B)
S1e = sum(wb[j]*rp[j][1]**-0.5*(1/(4*B*B) + (rp[j][1]-1)*rp[j][1]**2/t0**2) for j in range(1, 18))
print("S9empty %.6f S1empty %.6f" % (S9e, S1e))
tmax = int(B/(1.5*alpha - 1/M0)); taumax = int(9*B/(0.5*alpha - 1/(3*M0)))
print("tmax", tmax, "taumax", taumax)
def S9(q, t):
    s = 0.0
    for j in range(1, 18):
        if j % q == 0:
            i = j//q
            s += wb[j]*min(1.0, (sinc2(1.5*alpha*i*t) + pi*i*abs(t)/M0)*kap(i*abs(t)/(3*M0)))
        else:
            s += wb[j]/(4*B*B)
    return s
def S1(q, tau):
    s = 0.0
    for j in range(1, 18):
        p, r = rp[j]
        if p % q == 0:
            i = p//q
            v = min(1.0, (sinc2(0.5*alpha*i*tau/r) + 3*pi*i*abs(tau)/(9*M0*r))*kap(i*abs(tau)/(9*M0*r)))
            s += wb[j]*r**-0.5*(v + (r-1)*r*r/t0**2)
        else:
            s += wb[j]*r**-0.5*(1/(4*B*B) + (r-1)*r*r/t0**2)
    return s
def ok5(q, t):
    g = gcd(q, abs(t))
    while g % 3 == 0: g //= 3
    if g != 1: return False
    if q % 3 == 0 and t % 3: return False
    if q % 9 == 0 and t % 9 == 0: return False
    return True
print("== 3|x listed (q0, |t|, S9); also near-misses within 0.02 below")
for q in range(1, 18):
    for t in range(1, tmax+1):
        if not ok5(q, t): continue
        s = S9(q, t)
        if s >= th9: print("  LIST", q, t, round(s, 4))
        elif s >= th9 - 0.02: print("  near", q, t, round(s, 4))
P = [1,2,4,5,7,8,10,11,13,14,16,17]
print("== 3∤x listed")
for q in P:
    L = []; near = []
    for tau in range(1, taumax+1):
        if gcd(q, tau) != 1: continue
        if tau % 9 not in (q % 9, (-q) % 9): continue
        s = S1(q, tau)
        if s >= th1: L.append((tau, round(s, 3)))
        elif s >= th1 - 0.01: near.append((tau, round(s, 4)))
    print("  q0", q, "listed", [x[0] for x in L], "max", max([x[1] for x in L], default=None), "near", near)
# same without the mod-9 filter, to see what the filter removes
print("== 3∤x without mod-9 filter (counts)")
for q in P:
    c = sum(1 for tau in range(1, taumax+1) if gcd(q, tau) == 1 and S1(q, tau) >= th1)
    print("  q0", q, c)
