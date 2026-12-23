"""P14: the companion's construction with SURJECTIVE ends instead of injective ends.
Ends: m = lam*L uniform draws from the L labels of D whose image is exactly a set E of size e*L (e <= lam).
Centre: a = (1-lam)L draws, exactly h = q*a from E, the rest from F = D \\ E.
Rate per b:  C = .8 + .2*[R_end(lam,e) + (1-lam)*KL(q||e)]
Coverage:    Z = 1 - .2*(1-e)*exp(-(1-q)(1-lam)/(1-e))
R_end(lam,e) = -(1/L) log Pr(m draws from L labels occupy exactly eL labels)  (occupancy LDP, saddle point).
e = lam is the companion's construction (R_end = I(lam)).  Standard library only."""
import math, sys

def KL(q, l):
    a = 0.0 if q == 0 else q * math.log(q / l)
    return a + (1 - q) * math.log((1 - q) / (1 - l))

def H(x):
    return 0.0 if x in (0, 1) else -x*math.log(x) - (1-x)*math.log(1-x)

def I(t):
    return t + (1 - t) * math.log(1 - t)

def zsolve(mu):
    # mu = m/k >= 1 ; solve z e^z/(e^z-1) = mu  (z=0 <-> mu=1)
    if mu <= 1 + 1e-15:
        return 0.0
    lo, hi = 1e-14, 200.0
    for _ in range(300):
        z = (lo+hi)/2
        if z*math.exp(z)/math.expm1(z) < mu: lo = z
        else: hi = z
    return (lo+hi)/2

def R_end(lam, e):
    """-(1/L) log [ C(L,eL) Surj(lam L, eL) / L^(lam L) ]  to leading order."""
    if e >= lam - 1e-15:
        return I(lam)
    mu = lam / e
    z = zsolve(mu)
    # log Surj(m,k) ~ m log m - m + k log(e^z - 1) - m log z   (per L: multiply by L)
    logsurj = lam*math.log(lam) - lam + e*math.log(math.expm1(z)) - lam*math.log(z)
    # log L^m per L = lam log L ; log Surj has m log L via m log m = lam L (log lam + log L): cancels
    return -(H(e) + logsurj)

# exact check of R_end at finite L by DP over occupied count
def exact_R(Lb, lam, e):
    m = round(lam*Lb); k = round(e*Lb)
    lp = [-math.inf]*(Lb+1); lp[0] = 0.0
    for j in range(m):
        new = [-math.inf]*(Lb+1)
        for c in range(0, min(j, Lb)+1):
            if lp[c] == -math.inf: continue
            for cc, v in ((c, lp[c] + (math.log(c/Lb) if c else -math.inf)),
                          (c+1, lp[c] + math.log((Lb-c)/Lb))):
                if v == -math.inf or cc > Lb: continue
                w = new[cc]
                new[cc] = v if w == -math.inf else max(w, v) + math.log1p(math.exp(-abs(w-v)))
        lp = new
    return -lp[k]/Lb

def C(lam, e, q):
    return .8 + .2*(R_end(lam, e) + (1-lam)*KL(q, e))

def Z(lam, e, q):
    return 1 - .2*(1-e)*math.exp(-(1-q)*(1-lam)/(1-e))

if __name__ == "__main__":
    print("companion points (e = lam):")
    for lam, q in ((.332, .034), (.332, 0.0)):
        print(f"  lam={lam} q={q}: C={C(lam, lam, q):.10f} Z={Z(lam, lam, q):.10f}")
    print("R_end saddle vs exact DP (L=1000):")
    for lam, e in ((.3, .3), (.3, .28), (.3, .25), (.33, .30)):
        print(f"  lam={lam} e={e}: saddle {R_end(lam,e):.5f}  exact {exact_R(1000, lam, e):.5f}")
    # optimise Z subject to C <= rate, lam <= cap
    for rate in (.85, .867):
        for cap in (.3326,):
            best = (0,)
            n = 120
            for i in range(1, n+1):
                lam = cap*i/n
                for j in range(1, n+1):
                    e = lam*j/n
                    # largest admissible q is not monotone; scan q
                    for kq in range(0, 200):
                        q = 0.6*kq/200
                        if q >= 1: break
                        c = C(lam, e, q)
                        if c <= rate:
                            zz = Z(lam, e, q)
                            if zz > best[0]: best = (zz, lam, e, q, c)
            print(f"rate {rate}, cap {cap}: best Z={best[0]:.6f} at lam={best[1]:.4f} e={best[2]:.4f} q={best[3]:.4f} C={best[4]:.6f}")
