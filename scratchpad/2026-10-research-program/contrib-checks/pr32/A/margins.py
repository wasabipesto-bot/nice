# Referee A, PR 32: recompute every numerical margin of PROOF.md at the threshold.
# Own code; high-precision decimal for sin/sqrt (60 digits), integers exact.
from decimal import Decimal as D, getcontext
getcontext().prec = 60
import sys

def isprime(n):
    if n < 2: return False
    for p in (2,3,5,7,11,13,17,19,23,29,31,37):
        if n % p == 0: return n == p
    d, s = n-1, 0
    while d % 2 == 0: d //= 2; s += 1
    for a in (2,3,5,7,11,13,17,19,23,29,31,37):
        x = pow(a, d, n)
        if x in (1, n-1): continue
        for _ in range(s-1):
            x = x*x % n
            if x == n-1: break
        else: return False
    return True

PI = D("3.14159265358979323846264338327950288419716939937510582097494")
def sin(x):
    x = D(x)
    k = (x/(2*PI)).to_integral_value()
    x = x - 2*PI*k
    t = x; s = x; n = 1
    while True:
        t = -t*x*x/((2*n)*(2*n+1)); n += 1
        if abs(t) < D(10)**-55: break
        s += t
    return s
def sqrt(x): return D(x).sqrt()
def W(t):
    t = abs(D(t))
    return (2 - t + sin(PI*t)/PI)/4 if t <= 2 else D(0)
def DT(T, z):  # Fejer kernel
    z = D(z)
    if z == 0: return D(1)
    return (sin(PI*T*z)/(T*sin(PI*z)))**2

P = 3603600
while not isprime(P): P += 1
out = []
def rep(name, val, ok):
    out.append(f"{name}: {val}  {'OK' if ok else 'FAIL'}")

rep("smallest prime >= 3,603,600", P, True)
rep("P mod 3", P % 3, True)
for PP in (P,):
    m = 7*PP; b = m+1
    E = -(-m//10); T = (E-5)//2
    rep("E, T", (E, T), True)
    rep(".3499P < T < .35P", (D(T)/PP), D("0.3499") < D(T)/PP < D("0.35"))
    rep("m/T < 20.01", D(m)/T, D(m)/T < D("20.01"))
    rep("b/T < 20.01", D(b)/T, D(b)/T < D("20.01"))
    u = sqrt(m)/T
    rep("sqrt(m)/T < .004", u, u < D("0.004"))
    n2 = -(-T//2)
    cost = u*(D(b)/n2 - D("0.5")) + D(8)/D(b)**3
    rep("median P-not-dividing-h cost (b/n2-1/2)*sqrt(m)/T + 8/b^3 < .161", cost, cost < D("0.161"))
    rep(".161+13*.026 < .5", D("0.161")+13*D("0.026"), D("0.161")+13*D("0.026") < D("0.5"))
    for r in (1, 7):
        th = D(r)**D("0.75") if False else sqrt(sqrt(D(r)**3))
        bound = th/(2*T*sqrt(D("0.026")))
        rep(f"theta bound r={r} (<.001)", bound, bound < D("0.001"))
        tau = m*th/(D("3.14")*T*sqrt(D("0.026")))
        rep(f"|tau| bound r={r}, 7 not | x (<=180)", tau, tau < 181)
    t7 = D(PP)/(D("3.14")*T*sqrt(D("0.026")))
    rep("7|x: |t| < 6", t7, t7 < 6)
    rep("sin(pi t) >= 3.14 t at t=.001", sin(PI*D("0.001"))/D("0.001"), sin(PI*D("0.001"))/D("0.001") >= D("3.14"))
    # odd wall
    for (q, tau) in ((13, 180), (13, 245), (13, 396)):
        rep(f"100*7*q*|tau| <= P for q={q},|tau|={tau}", 100*7*q*tau, 100*7*q*tau <= PP)
    wall = D(PP)/2 + 7 + 42*13 + sqrt(182*D(PP))
    rep("odd wall P/2+553+sqrt(182P) < .7P", wall/PP, wall < D(7)*PP/10)
    # section 3
    th = (1 - D(13*180)/m)/12
    rep("theta >= (1-13*180/m)/q > .08 (q=12)", th, th > D("0.08"))
    Ub = D(7)**D(1)*sqrt(D(7))/(T*T*(sin(PI*th))**2)
    rep("|U| non-multiples < 1e-8", Ub, Ub < D("1e-8"))
    c45 = 7*D(m)/(D("3.14")*T)
    rep("7m/(3.14T) < 45", c45, c45 < 45)
    u3 = (1 + D(294)/(T*T))/sqrt(D(7))
    rep("(3) < .379", u3, u3 < D("0.379"))
    w6 = 2*W(D(6*PP)/b) + 2*W(D(12*PP)/b)
    rep("2W(6P/b)+2W(12P/b) < .68", w6, w6 < D("0.68"))
    tot = D("0.161") + D("0.68")*D("0.379") + D("0.000001")
    rep("q>=6 total < .5", tot, tot < D("0.5"))
    s2 = sum(D(1)/(l*l) for l in range(1, 7))
    tot = D("0.161") + D("0.379")*(D(45)/64)**2*D("1.5") + D("0.000001")
    rep("sum_{l<=6} l^-2 < 1.5", s2, s2 < D("1.5"))
    rep("|tau|>=64 total < .5", tot, tot < D("0.5"))
    sep = 16*45**3 + 8**3*64**2
    rep("16*45^3+8^3*64^2 < P", sep, sep < PP)
    sep2 = 144*26**3 + 7*40**3
    rep("144*26^3+7*40^3 < P", sep2, sep2 < PP)
    DT46 = (D(m)/(D("3.14")*46*T))**2
    rep("D_T at distance 46/m < .020", DT46, DT46 < D("0.020"))
    # exact Fejer at 46/m (true value)
    rep("  (actual D_T(46/m))", DT(T, D(46)/m), True)
    rep("V(0) >= (1-.02)/2 > .49 -> .245", (1-DT46)/2, (1-DT46)/2 > D("0.49"))
    # c(u) sum lemma (worst case search over t and lambda)
    def c(uu):
        uu = D(uu)
        if abs(uu) < D("1e-30"): return D("0.5")
        if abs(abs(uu)-1) < D("1e-30"): return D("0.25")
        return abs(sin(PI*uu))/(2*PI*abs(uu*(1-uu*uu)))
    worst = D(0)
    for lam in (D("0.999"), D("0.9995"), D(1)):
        for i in range(0, 101):
            t = D(i)/200
            sm = sum(c(lam*(p - t)) for p in range(-60, 61))
            worst = max(worst, sm)
    rep("max_{lambda,t} sum_p |c(lambda(p-t))| (grid, |p|<=60) < 1.5", worst, worst < D("1.5"))
    tail = D("0.4")*(D(1)/D("2.5")**3 + 1/(2*D("2.5")**2))
    rep("their bound 1+.251+2*.086+tail", 1+D("0.251")+2*D("0.086")+tail, 1+D("0.251")+2*D("0.086")+tail < D("1.5"))
    pn = D("0.004")*D("1.5")*D(m)/T + D(8)/D(b)**3
    pn2 = u*D("1.5")*D(m)/T + D(8)/D(b)**3
    rep("sine^2 P-not-dividing-h cost < .121 (with .004 / exact)", (pn, pn2), pn2 < D("0.121"))
    r0 = 1/(T*T*sin(PI/7)**2)
    tail9 = D("0.4")*(D(1)/343 + D(1)/(2*49))
    Vj = r0 + D("1.5")*D("0.020") + tail9
    rep("|V(jP)| < .037", Vj, Vj < D("0.037"))
    rhs = D("0.121") + 6*D("0.379")*D("0.037") + D("0.000001")
    rep("sine^2 final: rhs < .245", rhs, rhs < D("0.245"))
    # section 4
    c911 = D(PP)/(D("3.14")*T)
    rep("P/(3.14T) < .911", c911, c911 < D("0.911"))
    tot = D("0.161") + D("1.5")*(D("0.911")/2)**2 + D("0.000001")
    rep("|t|>=2 total < .5", tot, tot < D("0.5"))
    H = (16*PP)//1000; S = (349*PP)//1000; R = (122*PP)//1000
    rep("H,S,R", (H, S, R), S <= T)
    for q in range(2, 13, 2):
        rad = D(7)*(T-1-q*H)/(q*PP)
        d0 = max(D(0), D(7)/(2*q) - rad) + D(7)/PP
        rep(f"|d0| bound q={q} (<.639)", d0, d0 < D("0.639"))
        rep(f"  interval length 2(T-1-qH) > q, q={q}", 2*(T-1-q*H), 2*(T-1-q*H) > q)
    rep("7H/P <= .112", D(7*H)/PP, D(7*H)/PP <= D("0.112"))
    rep("2(T-1) >= .699P", D(2*(T-1))/PP, 2*(T-1) >= D("0.699")*PP)
    rep(".249P-8 > 2R", (D("0.249")*PP-8, 2*R), D("0.249")*PP-8 > 2*R)
    small = (D(PP)/(2*27*S))**2
    rep("small freq cost (P/(54S))^2 < .003", small, small < D("0.003"))
    big = D(PP)**2/(4*R*S*1600)
    rep("remaining cost P^2/(6400RS) < .004", big, big < D("0.004"))
    M = D(R)/PP - small - big
    rep("M > .114", M, M > D("0.114"))
    lhs = D(H)/PP*D(S)/PP*M*sqrt(PP)
    rep("(H/P)(S/P)M sqrt(P) > 1+8/sqrt(P)", (lhs, 1+8/sqrt(PP)), lhs > 1+8/sqrt(PP))
    rep("H/P>.0159, S/P>.348, R/P>.121", (D(H)/PP, D(S)/PP, D(R)/PP), D(H)/PP > D("0.0159") and D(S)/PP > D("0.348") and D(R)/PP > D("0.121"))
    rep("T-1-12H > 0", T-1-12*H, T-1-12*H > 0)
print("\n".join(out))
print("FAILS:", sum('FAIL' in l for l in out))
